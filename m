From: "ldesgoui" <ldesgoui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord silently fails to open links in firefox
Date: Sat, 03 Apr 2021 21:27:28 +0000
Message-ID: <118432.c812927897@nixpkgs.nixlore.dev>
In-Reply-To: <118432@nixpkgs.nixlore.dev>
References: <118432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118432#issuecomment-812927897
X-GitHub-Login: ldesgoui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a wrapper to `firefox` that appends to `LD_LIBRARY_PATH`, shouldn't it prepend instead? https://github.com/NixOS/nixpkgs/blob/42a03e4728fc05cb9f123057670e41967f628360/pkgs/applications/networking/browsers/firefox/wrapper.nix#L124
