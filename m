From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ksmoothdock: qt514 -> qt515 (fix build)
Date: Fri, 25 Dec 2020 20:45:35 +0000
Message-ID: <106678.rc548910332@nixpkgs.nixlore.dev>
In-Reply-To: <106678.rc541195395@nixpkgs.nixlore.dev>
References: <106678@nixpkgs.nixlore.dev> <106678.rc541195395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106678#discussion_r548910332
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ksmoothdock/default.nix b/pkgs/applications/misc/ksmoothdock/default.nix
> @@ -25,6 +25,7 @@ mkDerivation rec {
>        url = "https://github.com/dangvd/ksmoothdock/commit/00799bef8a1c1fe61ef9274866267d9fe9194041.patch";
>        sha256 = "1nmb7gf1ggzicxz8k4fd67xhwjy404myqzjpgjym66wqxm0arni4";
>      })
> +    ./qt515.patch

Maybe contribute it upstream? Even if they won't accept it immediately, you can fetch it here.
