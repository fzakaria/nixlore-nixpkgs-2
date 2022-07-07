From: "DAlperin" <DAlperin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: init at 0.1.1
Date: Thu, 07 Jul 2022 00:57:51 +0000
Message-ID: <180299.c1176916237@nixpkgs.nixlore.dev>
In-Reply-To: <180299@nixpkgs.nixlore.dev>
References: <180299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180299#issuecomment-1176916237
X-GitHub-Login: DAlperin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For one, the nature of bun makes that very difficult to do. But besides that zig on Darwin is broken which would make that impossible to build for now. Additionally @sudosubin pointed out:
> And bun uses patched webkit on linux during the build by zig, and produces cross-platform outputs. I'm not sure the webkit can be built on darwin with nix.
