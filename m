From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Initial support for OpenRISC 1000
Date: Tue, 10 Nov 2020 13:35:34 +0000
Message-ID: <93368.rc520565329@nixpkgs.nixlore.dev>
In-Reply-To: <93368.patch.ebd89f6de189@nixpkgs.nixlore.dev>
References: <93368@nixpkgs.nixlore.dev> <93368.patch.ebd89f6de189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93368#discussion_r520565329
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
> @@ -33,59 +37,80 @@ let
> [...]
> -    ./0001-x86-Properly-merge-GNU_PROPERTY_X86_ISA_1_USED.patch
> -    ./0001-x86-Properly-add-X86_ISA_1_NEEDED-property.patch
> -  ] ++ lib.optional stdenv.targetPlatform.isiOS ./support-ios.patch;
> +    ./patches/2.31/0001-x86-Add-a-GNU_PROPERTY_X86_ISA_1_USED-note-if-needed.patch
> +    ./patches/2.31/0001-x86-Properly-merge-GNU_PROPERTY_X86_ISA_1_USED.patch
> +    ./patches/2.31/0001-x86-Properly-add-X86_ISA_1_NEEDED-property.patch
> +  ]
> +  ++ lib.optional stdenv.targetPlatform.isiOS ./support-ios.patch

was this one not moved?
