From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: p7zip wrapper reveals password
Date: Wed, 07 Apr 2021 05:48:31 +0000
Message-ID: <118654.c814620822@nixpkgs.nixlore.dev>
In-Reply-To: <118654@nixpkgs.nixlore.dev>
References: <118654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118654#issuecomment-814620822
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I'm reading this all correctly, it looks like the correct place to fix this issue is upstream:
https://github.com/jinfeihan57/p7zip/blob/295dac87f657de12f6165cb9d81404e079651a50/install.sh#L12-L13
An upstream PR to add the `exec` keyword seems appropriate. I can probably double-check this tomorrow and write one.
