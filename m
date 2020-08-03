From: "ggreif" <ggreif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] llvmPackages_11: start with 11.0.0rc2
Date: Mon, 03 Aug 2020 10:26:28 +0000
Message-ID: <94204.rc464328006@nixpkgs.nixlore.dev>
In-Reply-To: <94204.patch.5941dbb5a035@nixpkgs.nixlore.dev>
References: <94204@nixpkgs.nixlore.dev> <94204.patch.5941dbb5a035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94204#discussion_r464328006
X-GitHub-Login: ggreif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/11/clang/purity.patch b/pkgs/development/compilers/llvm/11/clang/purity.patch
> @@ -0,0 +1,30 @@
> [...]
> +-    if (!Args.hasArg(options::OPT_shared) && !IsStaticPIE) {
> +-      const std::string Loader =
> +-          D.DyldPrefix + ToolChain.getDynamicLinker(Args);
> +-      CmdArgs.push_back("-dynamic-linker");
> +-      CmdArgs.push_back(Args.MakeArgString(Loader));
> +-    }
> +   }
> +

Feel free to make a multi-line suggestion! (By dragging the `+` downwards, or adding a commit; as a reviewer you should have the rights.)
