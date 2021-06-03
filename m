From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] php: post-release spring cleaning and upgrade to 8.0 as default
Date: Thu, 03 Jun 2021 14:25:31 +0000
Message-ID: <125500.rc644839787@nixpkgs.nixlore.dev>
In-Reply-To: <125500@nixpkgs.nixlore.dev>
References: <125500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125500#discussion_r644839787
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/lsp-plugins/default.nix b/pkgs/applications/audio/lsp-plugins/default.nix
> @@ -1,7 +1,7 @@
>  { lib, stdenv, fetchFromGitHub, pkg-config, makeWrapper
>  , libsndfile, jack2
>  , libGLU, libGL, lv2, cairo
> -, ladspaH, php }:
> +, ladspaH, php74 }:

Should we replace php in the inputs rather than changing it in the file?
