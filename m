From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: add support for Darwin
Date: Thu, 30 Sep 2021 16:58:03 +0000
Message-ID: <140058.rc719596196@nixpkgs.nixlore.dev>
In-Reply-To: <140058.patch.f848a875360c@nixpkgs.nixlore.dev>
References: <140058@nixpkgs.nixlore.dev> <140058.patch.f848a875360c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140058#discussion_r719596196
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/tailscale/default.nix b/pkgs/servers/tailscale/default.nix
> @@ -36,7 +36,7 @@ buildGoModule rec {
>    meta = with lib; {
>      homepage = "https://tailscale.com";
>      description = "The node agent for Tailscale, a mesh VPN built on WireGuard";
> -    platforms = platforms.linux;
> +    platforms = platforms.unix;

```suggestion
```
default for buildGoModule
