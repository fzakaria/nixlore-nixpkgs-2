From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet: using nuget packages with native binaries in them
Date: Tue, 05 Mar 2024 00:07:05 +0000
Message-ID: <181373.c1977703909@nixpkgs.nixlore.dev>
In-Reply-To: <181373@nixpkgs.nixlore.dev>
References: <181373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181373#issuecomment-1977703909
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, nix-ld is is indeed a viable alternative to it, I've been using it for NativeAOT in one of my projects: https://github.com/GGG-KILLER/SimpleCompiler/blob/main/shell.nix

I didn't mention it before because only recently I've caved in and decided to use it, as before I wanted to keep a 100% pure nix environment and manually `patchelf`'d anything I needed.
