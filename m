From: "lopter" <lopter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting `services.tailscale.useRoutingFeatures = "server"` usually doesn't work
Date: Sun, 17 Nov 2024 18:16:20 +0000
Message-ID: <209119.c2481414899@nixpkgs.nixlore.dev>
In-Reply-To: <209119@nixpkgs.nixlore.dev>
References: <209119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209119#issuecomment-2481414899
X-GitHub-Login: lopter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I spent several hours yesterday struggling to understand that I was running into both [tailscale#3310], and [tailscale#4432].

This leaves me wondering why we could not introspect `extraUpFlags`, and `extraSetFlags`, instead of an `useRoutingFeatures` option, so that everything has a better chance to work out of the box? Or at least do the introspection and print appropriate warnings if `useRoutingFeatures` is not set?

[tailscale#3310]: https://github.com/tailscale/tailscale/issues/3310
[tailscale#4432]: https://github.com/tailscale/tailscale/issues/4432
