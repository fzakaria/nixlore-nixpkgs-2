From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] camunda-modeler: init at 5.13.0
Date: Sat, 09 Sep 2023 17:25:49 +0000
Message-ID: <246576.rc1320613397@nixpkgs.nixlore.dev>
In-Reply-To: <246576.patch.43655d6ee26d@nixpkgs.nixlore.dev>
References: <246576@nixpkgs.nixlore.dev> <246576.patch.43655d6ee26d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246576#discussion_r1320613397
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/camunda-modeler/default.nix b/pkgs/applications/misc/camunda-modeler/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "camunda-modeler";
> +  version = "5.13.0";
> +
> +  src = fetchurl {
> +    url = "https://github.com/camunda/camunda-modeler/releases/download/v${version}/camunda-modeler-${version}-linux-x64.tar.gz";
> +    sha256 = "sha256-/9Af/1ZP2Hkc0PP9yXObNDNmxe6riBNWSv+JaM7O5Vs=";

```suggestion
    hash = "sha256-/9Af/1ZP2Hkc0PP9yXObNDNmxe6riBNWSv+JaM7O5Vs=";
```
