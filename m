From: "evenbrenden" <evenbrenden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: localstack fails at runtime because of read-only filesystem (nix store)
Date: Fri, 17 Nov 2023 09:42:58 +0000
Message-ID: <245591.c1816045251@nixpkgs.nixlore.dev>
In-Reply-To: <245591@nixpkgs.nixlore.dev>
References: <245591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245591#issuecomment-1816045251
X-GitHub-Login: evenbrenden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My mistake, I did not run it in host mode. `/var` and `/usr` is restricted on NixOS, so you'll need to point `FILESYSTEM_ROOT` to a user-writable path.
