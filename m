From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zeek: 4.2.2 -> 5.1.2
Date: Sat, 07 Jan 2023 21:09:04 +0000
Message-ID: <180653.rc1064047341@nixpkgs.nixlore.dev>
In-Reply-To: <180653.rc1061758568@nixpkgs.nixlore.dev>
References: <180653@nixpkgs.nixlore.dev> <180653.rc1061758568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180653#discussion_r1064047341
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/spicy/default.nix b/pkgs/development/tools/parsing/spicy/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  inherit version;
> +
> +  src = fetchFromGitHub {
> +    owner = "zeek";
> +    repo = "spicy";
> +    rev = "v${version}";
> +    hash = "sha256-HcSDHmPRwfdG0GAsrT4CWvXi6s6xuwHLmHaKDUKlgbM=";
> +    fetchSubmodules = true;

On first look does not look like anything to security related is under the packages.
