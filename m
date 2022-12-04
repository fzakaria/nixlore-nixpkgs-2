From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] metal-cli: 0.11.0 -> 0.12.0
Date: Sun, 04 Dec 2022 13:23:20 +0000
Message-ID: <204421.rc1038970077@nixpkgs.nixlore.dev>
In-Reply-To: <204421.patch.517ce3aba91e@nixpkgs.nixlore.dev>
References: <204421@nixpkgs.nixlore.dev> <204421.patch.517ce3aba91e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204421#discussion_r1038970077
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/metal-cli/default.nix b/pkgs/development/tools/metal-cli/default.nix
> @@ -1,24 +1,31 @@
> [...]
> +  version = "0.12.0";
>  
>    src = fetchFromGitHub {
>      owner = "equinix";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-tbnG/MF83cAnsG2LOqdQSGF2XT+UWSzIpxVbkolzEQQ=";
> +    has = "sha256-oPMojw6CGncBJ8PZOTrzvQu2gRs1cw1Jwi38eOZggI8=";

```suggestion
    hash = "sha256-oPMojw6CGncBJ8PZOTrzvQu2gRs1cw1Jwi38eOZggI8=";
```
