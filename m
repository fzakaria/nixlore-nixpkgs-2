From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] all-packages.nix: remove `inherit (*xorg) *`'s
Date: Fri, 14 Oct 2022 17:36:12 +0000
Message-ID: <195874.rc995987208@nixpkgs.nixlore.dev>
In-Reply-To: <195874.patch.61c3058bcb48@nixpkgs.nixlore.dev>
References: <195874@nixpkgs.nixlore.dev> <195874.patch.61c3058bcb48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195874#discussion_r995987208
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wlroots/0.15.nix b/pkgs/development/libraries/wlroots/0.15.nix
> @@ -22,15 +22,14 @@ stdenv.mkDerivation rec {
>    # $out for the library and $examples for the example programs (in examples):
>    outputs = [ "out" "examples" ];
>  
> -  strictDeps = true;

Likely an unintended change?
(It's still in 0.14.nix and you did add it in https://github.com/NixOS/nixpkgs/pull/172186.)

Other than that I didn't notice anything strange :)
