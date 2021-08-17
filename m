From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] linuxPackages.ply: 1.0.beta1-9e810b1 -> 2.1.1
Date: Tue, 17 Aug 2021 04:33:30 +0000
Message-ID: <134266.rc690026066@nixpkgs.nixlore.dev>
In-Reply-To: <134266.rc689608125@nixpkgs.nixlore.dev>
References: <134266@nixpkgs.nixlore.dev> <134266.rc689608125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134266#discussion_r690026066
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ply/default.nix b/pkgs/os-specific/linux/ply/default.nix
> @@ -3,7 +3,7 @@
>  assert kernel != null -> lib.versionAtLeast kernel.version "4.0";

The assertion condition should be assigned to `meta.broken` so.
