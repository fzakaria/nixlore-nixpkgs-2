From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {re3,reVC,reLCS}: init at unstable-2021-09-03
Date: Tue, 13 Jul 2021 20:46:43 +0000
Message-ID: <130089.rc669098303@nixpkgs.nixlore.dev>
In-Reply-To: <130089.patch.e01a2737cb04@nixpkgs.nixlore.dev>
References: <130089@nixpkgs.nixlore.dev> <130089.patch.e01a2737cb04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130089#discussion_r669098303
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/re3/default.nix b/pkgs/games/re3/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  lcs = callPackage ./base.nix rec {
> +    pname = "reLCS";
> +    version = "12-07-2021";
> +
> +    src = fetchFromGitHub {
> +      repo = "re3";
> +      owner = "GTAmodding";

```suggestion
      owner = "GTAmodding";
      repo = "re3";
      rev = "a4b92fe9bec17ad00dc436574f57844c4b8d49f5";
      sha256 = "5CPgDhUgkB0B5EApwkdhh7qqEbtCE3Fee1CKu3BTGz4=";
    };
  };

  miami = callPackage ./base.nix rec {
    pname = "reVC";
    version = "12-07-2021";

    src = fetchFromGitHub {
      owner = "GTAmodding";
      repo = "re3";
      rev = "523b23339cd761d934501dcbcc059d131b5a28c4";
      sha256 = "Cb9C9Gh1VGPPwF2uO82wOdxD2rfaixdkBsClx3OFNvU=";
    };
  };

  lcs = callPackage ./base.nix rec {
    pname = "reLCS";
    version = "12-07-2021";

    src = fetchFromGitHub {
      owner = "GTAmodding";
      repo = "re3";
```
