From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Patch arrow version
Date: Fri, 07 May 2021 22:18:23 +0000
Message-ID: <122105.rc628572324@nixpkgs.nixlore.dev>
In-Reply-To: <122105.patch.c36cc78da936@nixpkgs.nixlore.dev>
References: <122105@nixpkgs.nixlore.dev> <122105.patch.c36cc78da936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122105#discussion_r628572324
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/oci-cli/default.nix b/pkgs/tools/admin/oci-cli/default.nix
> @@ -46,7 +46,8 @@ python3Packages.buildPythonApplication rec {
>        --replace "cryptography==3.2.1" "cryptography" \
>        --replace "pyOpenSSL==19.1.0" "pyOpenSSL" \
>        --replace "PyYAML==5.3.1" "PyYAML" \
> -      --replace "six==1.14.0" "six"
> +      --replace "six==1.14.0" "six" \
> +      --replace "arrow==0.17.0" "arrow"

To comply with [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#submitting-changes) please have the commit message name be of the format
```
<pkg-name>: <subject-line>
```
for more examples, please look at https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#submitting-changes

in your case, the commit message should be:
```
oci-cli: patch arrow version
```
