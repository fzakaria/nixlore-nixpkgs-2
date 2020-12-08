From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-wrapper: prevent duplicate path entries
Date: Tue, 08 Dec 2020 05:25:27 +0000
Message-ID: <104665.c740384737@nixpkgs.nixlore.dev>
In-Reply-To: <104665@nixpkgs.nixlore.dev>
References: <104665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104665#issuecomment-740384737
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I parse this correctly, this will make `--prefix` no-op too, when the value is already in the variable.

And, thanks to bash, the code is even less legible than before :crying_cat_face:
