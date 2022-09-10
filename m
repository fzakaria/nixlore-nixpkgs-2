From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yubico-piv-tool: 2.2.1 -> 2.3.0
Date: Sat, 10 Sep 2022 19:02:10 +0000
Message-ID: <190066.rc967691249@nixpkgs.nixlore.dev>
In-Reply-To: <190066.patch.3b8f466ff04e@nixpkgs.nixlore.dev>
References: <190066@nixpkgs.nixlore.dev> <190066.patch.3b8f466ff04e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190066#discussion_r967691249
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/yubico-piv-tool/default.nix b/pkgs/tools/misc/yubico-piv-tool/default.nix
> @@ -4,11 +4,11 @@
> [...]
> -  version = "2.2.1";
> +  version = "2.3.0";
>  
>    src = fetchurl {
>      url = "https://developers.yubico.com/yubico-piv-tool/Releases/yubico-piv-tool-${version}.tar.gz";
> -    sha256 = "sha256-t+3k3cPW4x3mey4t3NMZsitAzC4Jc7mGbQUqdUSTsU4=";
> +    hash = "sha256-oCoS2VRdHvehuZhgbYm3tlWl9aFDdzbPUdsIP4dvVak=";
>    };

```suggestion

  postPatch = ''
    substituteInPlace CMakeLists.txt --replace "-Werror" ""
  '';

```
