From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages: websocket_client -> websocket-client
Date: Tue, 15 Jun 2021 11:59:45 +0000
Message-ID: <126940.rc651719484@nixpkgs.nixlore.dev>
In-Reply-To: <126940.patch.7b4d273d3cf9@nixpkgs.nixlore.dev>
References: <126940@nixpkgs.nixlore.dev> <126940.patch.7b4d273d3cf9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126940#discussion_r651719484
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -52,4 +52,5 @@ mapAliases ({
>    smart_open = smart-open; # added 2021-03-14
>    smmap2 = throw "smmap2 has been deprecated, use smmap instead."; # added 2020-03-14
>    topydo = throw "python3Packages.topydo was moved to topydo"; # 2017-09-22
> +  websocket-client = websocket-client;

```suggestion
  websocket_client = websocket-client;
```
