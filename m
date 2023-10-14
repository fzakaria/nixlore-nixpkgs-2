From: "tymscar" <tymscar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.*: also fetch source for aarch64-linux
Date: Sat, 14 Oct 2023 01:11:42 +0000
Message-ID: <249659.c1762459625@nixpkgs.nixlore.dev>
In-Reply-To: <249659@nixpkgs.nixlore.dev>
References: <249659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249659#issuecomment-1762459625
X-GitHub-Login: tymscar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I will review this in more detail tomorrow, but it should fix https://youtrack.jetbrains.com/issue/RUST-12127/Rust-rover-remote-server-needs-a-licence-but-I-cant-get-one
> 
> I don't think this is the case: this PR is purely about adding aarch64-linux sources, it doesn't even guarantee support for Nix builds of any product. `jetbrains.rust-rover` will probably fail for being unable to patch x86_64 binaries before this PR, and fail for not finding the x86_64-specific folder in the aarch64 tarball afterwards.
> 
> https://github.com/NixOS/nixpkgs/blob/10a2d008cf8eafbf3069b8503a9d9bcbe3be0cad/pkgs/applications/editors/jetbrains/default.nix#L326-L347
> 
> FYI, there are no rebuilds on platforms other than aarch64-linux: https://gist.github.com/GrahamcOfBorg/d56cf79effd3294fbc84ceb6521b3f54

Oh, fair enough. I dont know about about that to be able to help
