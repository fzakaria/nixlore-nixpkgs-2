From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roon-bridge: fix roon bridge service breakage
Date: Mon, 12 Dec 2022 16:09:31 +0000
Message-ID: <205677.rc1046030695@nixpkgs.nixlore.dev>
In-Reply-To: <205677.patch.9ccb6a3ac678@nixpkgs.nixlore.dev>
References: <205677@nixpkgs.nixlore.dev> <205677.patch.9ccb6a3ac678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205677#discussion_r1046030695
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/roon-bridge/default.nix b/pkgs/servers/roon-bridge/default.nix
> @@ -1,4 +1,5 @@
> -{ alsa-lib
> +{ callPackage

This makes no sense, you add `callPackage` as an input, but it doesn't get used anywhere.
