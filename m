From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lldb: Switch from llvmPackages_latest to llvmPackages
Date: Mon, 29 Mar 2021 08:06:59 +0000
Message-ID: <116736.c809167235@nixpkgs.nixlore.dev>
In-Reply-To: <116736@nixpkgs.nixlore.dev>
References: <116736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116736#issuecomment-809167235
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So basically the question is do we point the aliases for the individual LLVM packages to `llvmPackages` or `llvmPackages_latest`?
> I guess `llvmPackages_latest` would make more sense (i.e. I'd need to change this PR) but I'm fine with both as long as it isn't a mix of both (which IMO only causes unnecessary problems and confusion).
> 
> I'd also like to move them to `pkgs/top-level/aliases.nix` to ensure they aren't used in Nixpkgs (they're convenient for users but IMO packages in Nixpkgs should use (mainly) `llvmPackages.stdenv`). Any objections?

That makes sense to me.
