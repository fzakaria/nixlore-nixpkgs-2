From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: doc: base installed tools should not be wrapped
Date: Sun, 08 Jan 2023 04:36:53 +0000
Message-ID: <209374.c1374706901@nixpkgs.nixlore.dev>
In-Reply-To: <209374@nixpkgs.nixlore.dev>
References: <209374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209374#issuecomment-1374706901
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as a meta point, maintainers have the option to also replace bare program names with /nix/store paths, as is done for shared objects; generally this is a lot of work, and wrapping is just easier, but for well described languages it is possible to do this automatically: bash has [resholve](https://github.com/abathur/resholve), see [docs](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/misc/resholve/README.md).
