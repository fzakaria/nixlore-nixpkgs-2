From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetch-scm: init at v0.1.5
Date: Thu, 23 Mar 2023 17:26:14 +0000
Message-ID: <222409.rc1146540088@nixpkgs.nixlore.dev>
In-Reply-To: <222409.patch.6efc090d5c15@nixpkgs.nixlore.dev>
References: <222409@nixpkgs.nixlore.dev> <222409.patch.6efc090d5c15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222409#discussion_r1146540088
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fetch-scm/default.nix b/pkgs/tools/misc/fetch-scm/default.nix
> @@ -0,0 +1,44 @@
> +{ stdenv, lib, fetchFromGitHub, guile }:
> +
> +let
> +  file = "fetch.scm";
> +  pkg = "fetch-scm";

please inline this and make sure the rest of the file doesn't have extra indentation
