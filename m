From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bisq: init at 1.7.0
Date: Sat, 10 Apr 2021 14:01:11 +0000
Message-ID: <119038.rc611048766@nixpkgs.nixlore.dev>
In-Reply-To: <119038@nixpkgs.nixlore.dev>
References: <119038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119038#discussion_r611048766
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/bisq-desktop/mkdeps.nix b/pkgs/applications/blockchains/bisq-desktop/mkdeps.nix
> @@ -0,0 +1,106 @@
> [...]
> +let
> +  common = callPackage ./common.nix {};
> +  jdk = common.jdk;
> +  version = common.version;
> +  pname = common.pname;
> +  src = common.src;
> +  grpc = common.grpc;
> +  gradle = common.gradle;

```suggestion
  inherit (common) jdk version pname grpc gradle;
```
