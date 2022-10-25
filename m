From: "NULLx76" <NULLx76@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-cursors: init at unstable-2022-08-23
Date: Tue, 25 Oct 2022 10:21:53 +0000
Message-ID: <191058.rc1004288944@nixpkgs.nixlore.dev>
In-Reply-To: <191058.patch.c03626c2e347@nixpkgs.nixlore.dev>
References: <191058@nixpkgs.nixlore.dev> <191058.patch.c03626c2e347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191058#discussion_r1004288944
X-GitHub-Login: NULLx76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/catppuccin-cursors/default.nix b/pkgs/data/icons/catppuccin-cursors/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    inkscape
> +    xcursorgen
> +  ];
> +
> +  postPatch = ''
> +    patchShebangs .

Might be nice to be more specific what needs to be patched, just like in the [comixcursors PR](https://github.com/NixOS/nixpkgs/pull/160069/commits/c2ea196a53f8703b76198c1d10aac4b529705b7c#diff-193be6e94eef9fae9d91f1f25778d1e7b96682219d5c86e6e6fa89035db190a7R36)
