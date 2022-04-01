From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: omnisharp can't find libhostfxr.so
Date: Fri, 01 Apr 2022 08:38:40 +0000
Message-ID: <166543.c1085613069@nixpkgs.nixlore.dev>
In-Reply-To: <166543@nixpkgs.nixlore.dev>
References: <166543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166543#issuecomment-1085613069
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, if I `unset DOTNET_ROOT`, omnisharp is still working.
So I guess it should be possible to fix this in:
https://github.com/NixOS/nixpkgs/blob/710fed5a2483f945b14f4a58af2cd3676b42d8c8/pkgs/development/tools/omnisharp-roslyn/default.nix#L98-L100
