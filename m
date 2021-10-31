From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] entangle: init at 3.0
Date: Sun, 31 Oct 2021 21:18:45 +0000
Message-ID: <142887.rc739877486@nixpkgs.nixlore.dev>
In-Reply-To: <142887.patch.78709f61dad7@nixpkgs.nixlore.dev>
References: <142887@nixpkgs.nixlore.dev> <142887.patch.78709f61dad7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142887#discussion_r739877486
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/entangle/default.nix b/pkgs/applications/video/entangle/default.nix
> @@ -0,0 +1,125 @@
> +{ lib
> +, stdenv
> +, fetchFromGitLab
> +, cmake
> +, libxml2 # for xmllint
> +, meson
> +, ninja
> +, perl # for pod2man

Please move the comments where the packages are used in native/buildInputs.
