From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] kakoune: find plugins with GitHub's search API
Date: Sun, 04 Apr 2021 14:32:57 +0000
Message-ID: <118109.rc606809842@nixpkgs.nixlore.dev>
In-Reply-To: <118109.rc606407624@nixpkgs.nixlore.dev>
References: <118109@nixpkgs.nixlore.dev> <118109.rc606407624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118109#discussion_r606809842
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/kakoune/plugins/generated.nix b/pkgs/applications/editors/kakoune/plugins/generated.nix
> @@ -41,16 +41,41 @@ let
> [...]
> -      sha256 = "0syhhdlsm7vg6hcd2n2acag9g562z49rbb5smh5p2gnplhmp93i0";
> +      rev = "435cc240f3732770b19cc7dce9bdf65e22d6ed6a";
> +      sha256 = "0ahcz7z5i8bngjnkd6yr782wah873yxgm8xrwa9g8gkddvj3q6rw";
>      };
>      meta.homepage = "https://github.com/andreyorst/fzf.kak/";
>    };
>  
> +  kak-tree = buildKakounePluginFrom2Nix {

Thank you, I also realized this as well. I haven't had as much time as I'd like, ~~but I should have a few hours tomorrow to incorporate some of your suggestions and clean this up.~~ Looks like this might have to wait til the weekend unfortunately.
