From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sundials: fix download URL and hash
Date: Sat, 05 Jun 2021 23:28:32 +0000
Message-ID: <125316.rc646048207@nixpkgs.nixlore.dev>
In-Reply-To: <125316.patch.248748e0408d@nixpkgs.nixlore.dev>
References: <125316@nixpkgs.nixlore.dev> <125316.patch.248748e0408d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125316#discussion_r646048207
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sundials/default.nix b/pkgs/development/libraries/sundials/default.nix
> @@ -17,8 +17,8 @@ stdenv.mkDerivation rec {
>    outputs = [ "out" "examples" ];
>  
>    src = fetchurl {
> -    url = "https://computation.llnl.gov/projects/${pname}/download/${pname}-${version}.tar.gz";
> -    sha256 = "jW3QlP7Mu41uzEE0DsFqZfq6yC7UQVAj9tfBwjkOovM=";
> +    url = "https://github.com/LLNL/${pname}/releases/download/v${version}/${pname}-${version}.tar.gz";

```suggestion
    url = "https://github.com/LLNL/sundials/releases/download/v${version}/sundials-${version}.tar.gz";
```
