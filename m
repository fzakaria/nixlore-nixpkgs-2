From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: 1.72.1 -> 1.73.0
Date: Sat, 11 Nov 2023 04:54:42 +0000
Message-ID: <259989.c1806686890@nixpkgs.nixlore.dev>
In-Reply-To: <259989@nixpkgs.nixlore.dev>
References: <259989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259989#issuecomment-1806686890
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heads up, this bump breaks cross compilation of `crate2nix`-driven projects in a very weird way:

- https://github.com/nix-community/crate2nix/issues/313

If you use crate2nix to cross compile you might need to stick to 1.72.1 until we figure out what went wrong here.
