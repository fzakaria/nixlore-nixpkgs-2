From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.aiospamc: init at 0.9.0
Date: Mon, 07 Aug 2023 19:31:21 +0000
Message-ID: <208604.rc1286313743@nixpkgs.nixlore.dev>
In-Reply-To: <208604.patch.c9a6fbdf04bf@nixpkgs.nixlore.dev>
References: <208604@nixpkgs.nixlore.dev> <208604.patch.c9a6fbdf04bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208604#discussion_r1286313743
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiospamc/default.nix b/pkgs/development/python-modules/aiospamc/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [
> +    "aiospamc"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Python asyncio-based library that implements the SPAMC/SPAMD client protocol used by SpamAssassin";

```suggestion
    description = "Asyncio library implementing the SPAMC/SPAMD client protocol used in SpamAssassin";
```
