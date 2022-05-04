From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix / update pulseview and libsigrok
Date: Wed, 04 May 2022 13:58:23 +0000
Message-ID: <171380.rc864861352@nixpkgs.nixlore.dev>
In-Reply-To: <171380.rc863744901@nixpkgs.nixlore.dev>
References: <171380@nixpkgs.nixlore.dev> <171380.rc863744901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171380#discussion_r864861352
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.12/default.nix b/pkgs/development/libraries/qt-5/5.12/default.nix
> @@ -235,6 +235,8 @@ let
>          };
>        } ../hooks/qmake-hook.sh;
>  
> +      inherit stdenv;

Right, I should've figured that out. The change sounds sane, although there may be complications in individual cases. Definitely needs to be retargeted to `staging`.
