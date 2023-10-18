From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] supercronic: init at 0.2.27
Date: Wed, 18 Oct 2023 21:42:39 +0000
Message-ID: <216746.rc1364571611@nixpkgs.nixlore.dev>
In-Reply-To: <216746.patch.4a6ce1efede1@nixpkgs.nixlore.dev>
References: <216746@nixpkgs.nixlore.dev> <216746.patch.4a6ce1efede1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216746#discussion_r1364571611
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/supercronic/default.nix b/pkgs/tools/system/supercronic/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  checkInputs = [ python3 bash coreutils ];
> +  vendorHash = "sha256-oSwow6Ajh4HWrr+hfjlJIp1DOBCvN1Khm4tseWokxoc=";
> +
> +  src = fetchFromGitHub {
> +    owner = "aptible";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-vaRoWXrCi7dLofluldiCT1yH0yCa4j1g+llv1MZDhOY=";

Nit:

```suggestion
    hash = "sha256-vaRoWXrCi7dLofluldiCT1yH0yCa4j1g+llv1MZDhOY=";
```
