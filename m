From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3Packages.tensorflow-tensorboard` build failure on x86_64-linux as of `390ace73`
Date: Mon, 28 Mar 2022 01:29:05 +0000
Message-ID: <166020.c1080088345@nixpkgs.nixlore.dev>
In-Reply-To: <166020@nixpkgs.nixlore.dev>
References: <166020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166020#issuecomment-1080088345
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bisected this down to 93d94357d2b913ccfc0804b223519c230f015333 and https://github.com/NixOS/nixpkgs/pull/165984
