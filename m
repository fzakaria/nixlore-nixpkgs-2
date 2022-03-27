From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: add openFirewall option
Date: Sun, 27 Mar 2022 14:19:03 +0000
Message-ID: <165310.c1079941278@nixpkgs.nixlore.dev>
In-Reply-To: <165310@nixpkgs.nixlore.dev>
References: <165310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165310#issuecomment-1079941278
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When is opening the firewall needed? I have tailscale on 5+ NixOS hosts and never had the need to open them.

@Kranzes Some networks have annoying firewalls that prevent it from punching through properly. If you punch a port through manually on one side you can make it work anyway. Sometimes.
