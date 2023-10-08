From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glow: 1.5.0 -> 1.5.1
Date: Sun, 08 Oct 2023 04:29:39 +0000
Message-ID: <257931.rc1349620740@nixpkgs.nixlore.dev>
In-Reply-To: <257931.rc1349426910@nixpkgs.nixlore.dev>
References: <257931@nixpkgs.nixlore.dev> <257931.rc1349426910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257931#discussion_r1349620740
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/glow/default.nix b/pkgs/applications/editors/glow/default.nix
> @@ -3,19 +3,27 @@
> [...]
> +  version = "1.5.1";
>  
>    src = fetchFromGitHub {
>      owner = "charmbracelet";
>      repo = "glow";
>      rev = "v${version}";
> -    sha256 = "sha256-CI0S9XJtJQClpQvI6iSb5rcHafEUwr2V6+Fq560lRfM=";
> +    sha256 = "sha256-12UziCf3BO1z+W02slNCCvXhIkvZuVgXk++BdHG3gDI=";

fixed in https://github.com/NixOS/nixpkgs/pull/257931/commits/abbdc72d08ff5773aa2791bfb22ebdd1b88cff6f
