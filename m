From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] draft: hunter: init at 1.3.5
Date: Fri, 27 Nov 2020 11:12:06 +0000
Message-ID: <99898.rc531537690@nixpkgs.nixlore.dev>
In-Reply-To: <99898.rc531330758@nixpkgs.nixlore.dev>
References: <99898@nixpkgs.nixlore.dev> <99898.rc531330758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99898#discussion_r531537690
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hunter/default.nix b/pkgs/applications/misc/hunter/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +, gst_all_1
> +, libsixel
> +}:
> +
> +assert stdenv.isDarwin -> IOKit != null;
> +
> +let
> +  date = "2020-05-22";

Nothing changed upstream since May 25.
Shall I mark this PR as WIP until [upstream doesn't need nightly](https://github.com/rabite0/hunter/issues/89) anymore?
