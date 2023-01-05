From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/linux/default.nix: add gcc rebuild during bootstrap
Date: Thu, 05 Jan 2023 14:43:52 +0000
Message-ID: <209063.c1372308430@nixpkgs.nixlore.dev>
In-Reply-To: <209063@nixpkgs.nixlore.dev>
References: <209063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209063#issuecomment-1372308430
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another snag: `/nix/dir/does/not/exist` trips purity check of `darwin` compiler wrapper. Switched to `/nix/store` for now.
