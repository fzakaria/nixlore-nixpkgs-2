From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.hahomematic: 1.8.4 -> 1.8.5
Date: Sat, 18 Jun 2022 08:11:36 +0000
Message-ID: <176620.rc900722196@nixpkgs.nixlore.dev>
In-Reply-To: <176620.rc890531008@nixpkgs.nixlore.dev>
References: <176620@nixpkgs.nixlore.dev> <176620.rc890531008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176620#discussion_r900722196
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hahomematic/default.nix b/pkgs/development/python-modules/hahomematic/default.nix
> @@ -14,7 +14,7 @@
>  
>  buildPythonPackage rec {
>    pname = "hahomematic";
> -  version = "1.8.4";
> +  version = "1.8.5";
>    format = "pyproject";
>  
>    disabled = pythonOlder "3.9";

Looks good to me.

```bash
...nixpkgs]$ nix-build -A python38Packages.hahomematic
error: hahomematic-1.8.4 not supported for interpreter python3.8

...nixpkgs]$ nix-build -A python39Packages.hahomematic
these 25 paths will be fetched (31.22 MiB download, 95.93 MiB unpacked):
  /nix/store/15rny21bdydqyns7ny1cnbgcymriyall-python3.9-aiodns-3.0.0
[...]
```
