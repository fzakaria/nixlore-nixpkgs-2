From: "novoid" <novoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: some xfce panel plugins don't work unless defined in systemPackages
Date: Sun, 06 Aug 2023 14:20:32 +0000
Message-ID: <89302.c1666876404@nixpkgs.nixlore.dev>
In-Reply-To: <89302@nixpkgs.nixlore.dev>
References: <89302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89302#issuecomment-1666876404
X-GitHub-Login: novoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just moved the list of xfce packages including the add-ons/plugins from `homemanager/xfce.nix` to `configuration.nix` (NixOS without/outside of Home-Manager) and then it worked.

So with Home-manager, it seems to be the case that xfce plugins are not indexed/found.
