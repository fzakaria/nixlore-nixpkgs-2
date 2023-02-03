From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] home-assistant: 2023.2.0 -> 2023.2.1
Date: Fri, 03 Feb 2023 15:30:31 +0000
Message-ID: <214361.rc1095932708@nixpkgs.nixlore.dev>
In-Reply-To: <214361.patch.51f802be9d74@nixpkgs.nixlore.dev>
References: <214361@nixpkgs.nixlore.dev> <214361.patch.51f802be9d74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214361#discussion_r1095932708
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
> @@ -2970,7 +2970,8 @@
>        pyqvrpro
>      ];
>      "qwikswitch" = ps: with ps; [
> -    ]; # missing inputs: pyqwikswitch
> +      pyqwiikswitch

```suggestion
      pyqwikswitch
```
