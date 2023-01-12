From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] sphinx: 5.3.0 -> 6.1.3
Date: Thu, 12 Jan 2023 15:03:30 +0000
Message-ID: <210338.rc1068234063@nixpkgs.nixlore.dev>
In-Reply-To: <210338.rc1068229660@nixpkgs.nixlore.dev>
References: <210338@nixpkgs.nixlore.dev> <210338.rc1068229660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210338#discussion_r1068234063
X-GitHub-Login: ncfavier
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

Copied it straight from the removed .patch file. I think the length is fine; it's not like this is obvious.
