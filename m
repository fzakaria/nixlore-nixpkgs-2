From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zookeeper: 3.6.3 -> 3.7.1
Date: Sat, 22 Apr 2023 21:15:24 +0000
Message-ID: <226167.rc1174464757@nixpkgs.nixlore.dev>
In-Reply-To: <226167.patch.88f4f0f37591@nixpkgs.nixlore.dev>
References: <226167@nixpkgs.nixlore.dev> <226167.patch.88f4f0f37591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226167#discussion_r1174464757
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/zookeeper/default.nix b/pkgs/servers/zookeeper/default.nix
> @@ -6,11 +6,11 @@ let
> [...]
>    pname = "zookeeper";
> -  version = "3.6.3";
> +  version = "3.7.1";
>  
>    src = fetchurl {
>      url = "mirror://apache/zookeeper/${pname}-${version}/apache-${pname}-${version}-bin.tar.gz";
> -    sha512 = "3f7b1b7d9cf5647d52ad0076c922e108fa956e986b5624667c493cf6d8ff09d3ca88f623c79a799fe49c72e868cb3c9d0f77cb69608de74a183b2cbad10bc827";
> +    sha512 = "sha512-kQNiilB0X6GiibymZv2kqcCOwXxVzxPmaIfnunbpPbrmCh8f/WwQeYvjoWBpNE7LwAzrspvwPZzXCWzNCY7QEQ==";

```suggestion
    hash = "sha512-kQNiilB0X6GiibymZv2kqcCOwXxVzxPmaIfnunbpPbrmCh8f/WwQeYvjoWBpNE7LwAzrspvwPZzXCWzNCY7QEQ==";
```
