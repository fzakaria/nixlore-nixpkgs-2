From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rPackages.deldir fails to build on Darwin
Date: Fri, 21 Oct 2022 01:45:23 +0000
Message-ID: <196940.c1286351214@nixpkgs.nixlore.dev>
In-Reply-To: <196940@nixpkgs.nixlore.dev>
References: <196940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196940#issuecomment-1286351214
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh I haven't though to that way. a simpler invocation can be done with `nix-build . -A rPackages.A3` or with flakes `nix build .#rPackages.A3`
