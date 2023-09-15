From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fschat: init at 0.2.28
Date: Fri, 15 Sep 2023 12:01:11 +0000
Message-ID: <250918.rc1327191738@nixpkgs.nixlore.dev>
In-Reply-To: <250918@nixpkgs.nixlore.dev>
References: <250918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250918#discussion_r1327191738
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastchat/default.nix b/pkgs/development/python-modules/fastchat/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +, transformers
> +, protobuf
> +}:
> +let
> +  version = "0.2.28";
> +in
> +buildPythonPackage {
> +  pname = "fast-chat";

```suggestion
  pname = "fschat";
```
The pname should be the same as pypi's name.
https://pypi.org/project/fschat/
