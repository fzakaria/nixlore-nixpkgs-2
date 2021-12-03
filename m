From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Infer: Static Analysis suite by Facebook
Date: Fri, 03 Dec 2021 12:42:37 +0000
Message-ID: <148048.c985488518@nixpkgs.nixlore.dev>
In-Reply-To: <148048@nixpkgs.nixlore.dev>
References: <148048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148048#issuecomment-985488518
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe the clang stdenv is still better than the gcc stdenv for getting the pre-packaged clang to work.
~Probably the real reason why it didn't work is that it needs to be patchelf-ed: https://nixos.wiki/wiki/Packaging/Binaries~ idk why I thought they distributed a binary.
