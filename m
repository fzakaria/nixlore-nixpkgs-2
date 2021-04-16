From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.pysmartapp, python3Packages.pysmartthings, python3Packages.smhi, python3Packages.homeconnect
Date: Fri, 16 Apr 2021 18:54:28 +0000
Message-ID: <119628.rc615060664@nixpkgs.nixlore.dev>
In-Reply-To: <119628.patch.068cae5cc868@nixpkgs.nixlore.dev>
References: <119628@nixpkgs.nixlore.dev> <119628.patch.068cae5cc868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119628#discussion_r615060664
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysmartapp/default.nix b/pkgs/development/python-modules/pysmartapp/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  propagatedBuildInputs = [
> +    httpsig
> +  ];
> +
> +  pythonImportsCheck = [ "pysmartapp" ];
> +
> +  meta = with lib; {
> +    description = "A python implementation of the WebHook-based SmartThings SmartApp that uses asyncio and the dispatcher pattern to notify callbacks (coroutines or functions) of SmartApp lifecycle events";

I suggest to keep the `description` minimal.

```suggestion
    description = "Python implementation to work with SmartApp lifecycle events";
```

Use `longDescription` for additional information.
