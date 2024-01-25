From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netbird: Allow running multiple netbird networks in parallel
Date: Thu, 25 Jan 2024 16:10:20 +0000
Message-ID: <246055.rc1466602302@nixpkgs.nixlore.dev>
In-Reply-To: <246055.patch.c2d822e6b02a@nixpkgs.nixlore.dev>
References: <246055@nixpkgs.nixlore.dev> <246055.patch.c2d822e6b02a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246055#discussion_r1466602302
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird.md b/nixos/modules/services/networking/netbird.md
> @@ -0,0 +1,56 @@
> [...]
> +
> +The address will by default be `unix:///var/run/netbird-<name>`.
> +
> +It is also possible to overwrite default options passed to the service, for
> +example:
> +
> +```nix
> +services.netbirs.tunnels.wt1.environment = {

```suggestion
services.netbird.tunnels.wt1.environment = {
```
