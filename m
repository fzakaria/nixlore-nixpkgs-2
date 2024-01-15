From: "Cloudef" <Cloudef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `zig.hook` probably shouldn't rely on `-Dcpu=baseline`
Date: Mon, 15 Jan 2024 03:36:47 +0000
Message-ID: <247719.c1891251871@nixpkgs.nixlore.dev>
In-Reply-To: <247719@nixpkgs.nixlore.dev>
References: <247719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247719#issuecomment-1891251871
X-GitHub-Login: Cloudef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ended up replacing nixpkgs hook here https://github.com/Cloudef/zig2nix/commit/fd7931adc3e12e5458204d28ece7b2d38173c0a0 
The default flags are also problematic as you can't override them. For zig it seems to be a error to pass multiple -Doptimize so you can't build package with a different release mode for example.
