From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] sphinx: 5.3.0 -> 6.1.3
Date: Thu, 12 Jan 2023 14:59:48 +0000
Message-ID: <210338.rc1068229660@nixpkgs.nixlore.dev>
In-Reply-To: <210338@nixpkgs.nixlore.dev>
References: <210338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210338#discussion_r1068229660
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx/default.nix b/pkgs/development/python-modules/sphinx/default.nix
> @@ -32,33 +28,35 @@
> [...]
> +    /* One of the test images used a combining character `ä` that can be
> +       encoded multiple ways. This means the file's name can end up encoded
> +       differently depending on whether/which normal form the filesystem uses.
> +
> +       For Nix this causes a different hash for a FOD depending on the
> +       filesystem where it is evaluated. This is problematic because hashes
> +       fail to match up when evaluating the FOD across multiple platforms.
> +    */

Very lengthy commit for that it causes different FODs on different file systems/normalizations but fine for me.
