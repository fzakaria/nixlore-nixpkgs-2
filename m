From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] llvm_11: patch to recognize Genode platform triples
Date: Fri, 12 Feb 2021 08:46:51 +0000
Message-ID: <112278.rc575065793@nixpkgs.nixlore.dev>
In-Reply-To: <112278@nixpkgs.nixlore.dev>
References: <112278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112278#discussion_r575065793
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/11/llvm-genode.patch b/pkgs/development/compilers/llvm/11/llvm-genode.patch
> @@ -0,0 +1,157 @@
> [...]
> +index bdcf10fd1640..46ed8e56cc31 100644
> +--- a/include/llvm/BinaryFormat/ELF.h
> ++++ b/include/llvm/BinaryFormat/ELF.h
> +@@ -348,6 +348,7 @@ enum {
> +   ELFOSABI_AROS = 15,          // AROS
> +   ELFOSABI_FENIXOS = 16,       // FenixOS
> +   ELFOSABI_CLOUDABI = 17,      // Nuxi CloudABI
> ++  ELFOSABI_GENODE = 18,        // Genode

Hm, this is a magic constant; what's its status? Is upstream considering adding it in 12 or 13 releases? Is it just a guess?
