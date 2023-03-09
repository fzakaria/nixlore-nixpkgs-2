From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dt-schema: 2022.1 -> 2022.12
Date: Thu, 09 Mar 2023 15:29:53 +0000
Message-ID: <207866.rc1131204029@nixpkgs.nixlore.dev>
In-Reply-To: <207866.r1333105822@nixpkgs.nixlore.dev>
References: <207866@nixpkgs.nixlore.dev> <207866.r1333105822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207866#discussion_r1131204029
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/dt-schema/default.nix b/pkgs/development/tools/dt-schema/default.nix
> @@ -1,31 +1,49 @@
> [...]
> -  src = fetchPypi {
> -    inherit pname version;
> -    sha256 = "sha256-G5KzuaMbbkuLK+cNvzBld1UwvExS6ZGVW2e+GXQRFMU=";
> +  src = fetchFromGitHub {
> +    # inherit pname version;
> +    owner = "devicetree-org";
> +    repo = "dt-schema";
> +    rev = "v" + version;

```suggestion
    rev = "v${version}";
```
