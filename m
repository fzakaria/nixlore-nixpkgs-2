From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: add firefox-policies w/ patch
Date: Sat, 24 Oct 2020 21:03:50 +0000
Message-ID: <94898.rc511514141@nixpkgs.nixlore.dev>
In-Reply-To: <94898.patch.55797064b20e@nixpkgs.nixlore.dev>
References: <94898@nixpkgs.nixlore.dev> <94898.patch.55797064b20e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94898#discussion_r511514141
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/packages.nix b/pkgs/applications/networking/browsers/firefox/packages.nix
> @@ -61,4 +61,37 @@ rec {
>        versionKey = "ffversion";
>      };
>    };
> +
> +  firefox-esr-68 = (common rec {

Why are we reintroducing firefox 68? Was this a side-effect of rebasing?
