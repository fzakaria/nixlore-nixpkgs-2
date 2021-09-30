From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: add support for Darwin
Date: Thu, 30 Sep 2021 17:40:43 +0000
Message-ID: <140058.rc719625481@nixpkgs.nixlore.dev>
In-Reply-To: <140058.patch.f848a875360c@nixpkgs.nixlore.dev>
References: <140058@nixpkgs.nixlore.dev> <140058.patch.f848a875360c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140058#discussion_r719625481
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/tailscale/default.nix b/pkgs/servers/tailscale/default.nix
> @@ -36,7 +36,6 @@ buildGoModule rec {
>    meta = with lib; {
>      homepage = "https://tailscale.com";
>      description = "The node agent for Tailscale, a mesh VPN built on WireGuard";
> -    platforms = platforms.linux;

Why was this removed? Shouldn't this be `platforms.linux ++ platforms.darwin`?
