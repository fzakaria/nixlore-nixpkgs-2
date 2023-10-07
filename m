From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glow: 1.5.0 -> 1.5.1
Date: Sat, 07 Oct 2023 01:37:14 +0000
Message-ID: <257931.rc1349426910@nixpkgs.nixlore.dev>
In-Reply-To: <257931.patch.4f1206ff05bd@nixpkgs.nixlore.dev>
References: <257931@nixpkgs.nixlore.dev> <257931.patch.4f1206ff05bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257931#discussion_r1349426910
X-GitHub-Login: natsukium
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

```suggestion
    hash = "sha256-12UziCf3BO1z+W02slNCCvXhIkvZuVgXk++BdHG3gDI=";
```
