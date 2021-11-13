From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustPlatform.buildRustPackage: packages that support cross compilation fail to build on platforms that are cross compilation targets
Date: Sat, 13 Nov 2021 09:03:34 +0000
Message-ID: <145726.c967871750@nixpkgs.nixlore.dev>
In-Reply-To: <145726@nixpkgs.nixlore.dev>
References: <145726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145726#issuecomment-967871750
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we generalise this fix? Always delete `.cargo/config.toml`? Or delete the section that matches the host platform? Or change the way we invoke cargo to avoid `--target` when we're not cross compiling.
