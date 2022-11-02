From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] swift: split build & Darwin support.
Date: Wed, 02 Nov 2022 13:45:13 +0000
Message-ID: <189977.rc1011792571@nixpkgs.nixlore.dev>
In-Reply-To: <189977.patch.a567024b44e9@nixpkgs.nixlore.dev>
References: <189977@nixpkgs.nixlore.dev> <189977.patch.a567024b44e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189977#discussion_r1011792571
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/sourcekit-lsp/default.nix b/pkgs/development/compilers/swift/sourcekit-lsp/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Language Server Protocol implementation for Swift and C-based languages";
> +    homepage = "https://github.com/apple/sourcekit-lsp";
> +    platforms = with lib.platforms; linux ++ darwin;
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ dtzWill trepetti dduan trundle stephank ];

Have all these people agreed to take on maintainership? Since this seems to be a newly added package.
