From: "kraem" <kraem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rivercarro: init at 0.1.1
Date: Sun, 16 Jan 2022 10:36:37 +0000
Message-ID: <154946.rc785421197@nixpkgs.nixlore.dev>
In-Reply-To: <154946.rc785340696@nixpkgs.nixlore.dev>
References: <154946@nixpkgs.nixlore.dev> <154946.rc785340696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154946#discussion_r785421197
X-GitHub-Login: kraem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rivercarro/default.nix b/pkgs/applications/misc/rivercarro/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +, scdoc
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "rivercarro";
> +  version = "0.1.1";
> +
> +  src = fetchgit {

:+1:
