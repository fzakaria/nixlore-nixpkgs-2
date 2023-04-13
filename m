From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] savvycan: init at v208
Date: Thu, 13 Apr 2023 13:54:56 +0000
Message-ID: <226008.rc1165560490@nixpkgs.nixlore.dev>
In-Reply-To: <226008.patch.feb891893453@nixpkgs.nixlore.dev>
References: <226008@nixpkgs.nixlore.dev> <226008.patch.feb891893453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226008#discussion_r1165560490
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sniffers/savvycan/default.nix b/pkgs/applications/networking/sniffers/savvycan/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +  pname = "SavvyCAN";
> +  version = "V208";
> +
> +  src = fetchFromGitHub {
> +    owner = "collin80";
> +    repo = "SavvyCAN";
> +    rev = "${version}";

The version number is `208`, `V` is a tag prefix

```suggestion
  version = "208";

  src = fetchFromGitHub {
    owner = "collin80";
    repo = "SavvyCAN";
    rev = "V${version}";
```
