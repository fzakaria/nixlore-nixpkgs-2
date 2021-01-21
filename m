From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mitmproxy: 5.3.0 -> 6.0.2
Date: Thu, 21 Jan 2021 07:38:40 +0000
Message-ID: <110091.rc561657283@nixpkgs.nixlore.dev>
In-Reply-To: <110091.patch.581ab1a2c918@nixpkgs.nixlore.dev>
References: <110091@nixpkgs.nixlore.dev> <110091.patch.581ab1a2c918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110091#discussion_r561657283
X-GitHub-Login: fabaff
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

```suggestion
  disabled = pythonAtLeast "3.8";
```
see https://github.com/mitmproxy/mitmproxy/blob/master/setup.py#L65
