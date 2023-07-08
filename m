From: "IogaMaster" <IogaMaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Initial buildZigPackage
Date: Sat, 08 Jul 2023 03:47:50 +0000
Message-ID: <241741.c1626715201@nixpkgs.nixlore.dev>
In-Reply-To: <241741@nixpkgs.nixlore.dev>
References: <241741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241741#issuecomment-1626715201
X-GitHub-Login: IogaMaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AndersonTorres 
How will I pass zig to the function here: https://github.com/NixOS/nixpkgs/blob/a2ded6cc85ab1ee9a72f924a4d5abb7e563f9708/pkgs/development/compilers/zig/0.10.nix#L82C3-L82C3

I do this so I can call `zig.buildZigPackage` and `zig_0_9.buildZigPackage` and each use their respective zig versions.
