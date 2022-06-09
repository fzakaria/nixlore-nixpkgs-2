From: "dgbuckley" <dgbuckley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kakoune plugins and update.py update
Date: Thu, 09 Jun 2022 19:51:54 +0000
Message-ID: <176964.rc893899140@nixpkgs.nixlore.dev>
In-Reply-To: <176964.rc893201343@nixpkgs.nixlore.dev>
References: <176964@nixpkgs.nixlore.dev> <176964.rc893201343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176964#discussion_r893899140
X-GitHub-Login: dgbuckley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/kakoune/plugins/generated.nix b/pkgs/applications/editors/kakoune/plugins/generated.nix
> @@ -1,235 +1,212 @@
> [...]
> -    meta.homepage = "https://github.com/occivink/kakoune-vertical-selection/";
> -  };
> -
> -  openscad-kak = buildKakounePluginFrom2Nix {
> -    pname = "openscad-kak";
> -    version = "2020-12-10";
> -    src = fetchFromGitHub {
> +    }

Good catch, I'll update. Thanks!
