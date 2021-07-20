From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amass: 3.13.3 -> 3.13.4
Date: Tue, 20 Jul 2021 08:29:43 +0000
Message-ID: <130727.rc672917460@nixpkgs.nixlore.dev>
In-Reply-To: <130727.patch.8f6fa9992ebf@nixpkgs.nixlore.dev>
References: <130727@nixpkgs.nixlore.dev> <130727.patch.8f6fa9992ebf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130727#discussion_r672917460
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/amass/default.nix b/pkgs/tools/networking/amass/default.nix
> @@ -5,13 +5,13 @@
> [...]
>      owner = "OWASP";
>      repo = "Amass";
>      rev = "v${version}";
> -    sha256 = "sha256-uIqnylq99P9M8nOuqkKl7fGIVfYO6cO0DAQ4eaC2qyY=";
> +    sha256 = "0zlkr0r06w3y34nx174wyfwk69i2q0bcq88kfvb0j3d28fdh5p31";
>    };
>  
>    vendorSha256 = "sha256-LOnnvidUdDDhNPWM+o0Ef4NqRboi89s0DzDwuxi0nl8=";

```suggestion
  vendorSha256 = "065n1vhj5003ay4pflp418w32s84jvza52lghj6cpcdzs0rwgc45";
```
