From: "cbourjau" <cbourjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update cli11 and micromamba
Date: Sun, 26 Jun 2022 07:05:12 +0000
Message-ID: <178807.rc906767290@nixpkgs.nixlore.dev>
In-Reply-To: <178807.rc906712695@nixpkgs.nixlore.dev>
References: <178807@nixpkgs.nixlore.dev> <178807.rc906712695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178807#discussion_r906767290
X-GitHub-Login: cbourjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/cli11/default.nix b/pkgs/development/tools/misc/cli11/default.nix
> @@ -1,6 +1,7 @@
>  {
>    lib, stdenv,
>    fetchFromGitHub,
> +  catch2,
>    cmake,
>    gtest,
>    python3,

Should i run nixpkgs-fmt on the files while touching them or is that considered unnecessary noise in the pr?
