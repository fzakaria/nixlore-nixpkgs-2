From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Darwin Application Launcher creation expression
Date: Sun, 14 Nov 2021 22:35:53 +0000
Message-ID: <131891.rc748920673@nixpkgs.nixlore.dev>
In-Reply-To: <131891@nixpkgs.nixlore.dev>
References: <131891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131891#discussion_r748920673
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/makeicns/default.nix b/pkgs/applications/graphics/makeicns/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  };
> +
> +  dontConfigure = true;
> +
> +  buildInputs = [ Foundation AppKit Cocoa ];
> +
> +  patches = [
> +    ./patch-IconFamily.m.diff

This name is not very descriptive. It would help to know ~what~why it is done instead of just knowing which file in the source code is being patched.
