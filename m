From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] SPSDK fix and Pynitrokey 0.4.31 -> 0.4.34
Date: Wed, 22 Mar 2023 04:23:20 +0000
Message-ID: <221656.rc1144214797@nixpkgs.nixlore.dev>
In-Reply-To: <221656.patch.6f037e51aaa4@nixpkgs.nixlore.dev>
References: <221656@nixpkgs.nixlore.dev> <221656.patch.6f037e51aaa4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221656#discussion_r1144214797
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pynitrokey/default.nix b/pkgs/tools/security/pynitrokey/default.nix
> @@ -1,47 +1,67 @@
> [...]
> -  version = "0.4.31";
> +  version = "0.4.34";
>    format = "flit";
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "sha256-nqw5wUzQxKCBzYBRhqB6v7WWrF1Ojf8z6Kf1YUA9+wU=";
> +    sha256 = "sha256-lMXoDkNiAmGb6e4u/vZMcmXUclwW402YUGihLjWIr+U=";

```suggestion
    hash = "sha256-lMXoDkNiAmGb6e4u/vZMcmXUclwW402YUGihLjWIr+U=";
```
