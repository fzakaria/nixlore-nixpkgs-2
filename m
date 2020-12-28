From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ksmoothdock: qt514 -> qt515 (fix build)
Date: Mon, 28 Dec 2020 15:12:16 +0000
Message-ID: <106678.rc549381768@nixpkgs.nixlore.dev>
In-Reply-To: <106678.rc541195395@nixpkgs.nixlore.dev>
References: <106678@nixpkgs.nixlore.dev> <106678.rc541195395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106678#discussion_r549381768
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ksmoothdock/default.nix b/pkgs/applications/misc/ksmoothdock/default.nix
> @@ -25,6 +25,7 @@ mkDerivation rec {
>        url = "https://github.com/dangvd/ksmoothdock/commit/00799bef8a1c1fe61ef9274866267d9fe9194041.patch";
>        sha256 = "1nmb7gf1ggzicxz8k4fd67xhwjy404myqzjpgjym66wqxm0arni4";
>      })
> +    ./qt515.patch

Done https://github.com/dangvd/ksmoothdock/pull/123
