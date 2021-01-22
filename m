From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mitmproxy: 5.3.0 -> 6.0.2
Date: Fri, 22 Jan 2021 11:08:50 +0000
Message-ID: <110091.rc562559135@nixpkgs.nixlore.dev>
In-Reply-To: <110091.rc561657283@nixpkgs.nixlore.dev>
References: <110091@nixpkgs.nixlore.dev> <110091.rc561657283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110091#discussion_r562559135
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mitmproxy/default.nix b/pkgs/development/python-modules/mitmproxy/default.nix
> @@ -43,14 +43,14 @@
>  
>  buildPythonPackage rec {
>    pname = "mitmproxy";
> -  version = "5.3.0";
> +  version = "6.0.2";
>    disabled = isPy27;

Actually,
```suggestion
  disabled = pythonOlder "3.8";
```
