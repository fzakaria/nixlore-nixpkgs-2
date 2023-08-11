From: "Dox5" <Dox5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: llvmPackages_rocm.llvm
Date: Fri, 11 Aug 2023 09:06:38 +0000
Message-ID: <247801.c1674428187@nixpkgs.nixlore.dev>
In-Reply-To: <247801@nixpkgs.nixlore.dev>
References: <247801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247801#issuecomment-1674428187
X-GitHub-Login: Dox5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, thank you! I've got it building now :)

I uninstalled and reinstalled nix using the installation script (rather than the debian packages I was previously using) which seems to have done the trick as that now works with sandboxing turned on.

Closing as this is resolved now
