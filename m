From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poetry: don't use poetry2nix
Date: Sat, 04 Jun 2022 23:29:15 +0000
Message-ID: <176310.c1146702236@nixpkgs.nixlore.dev>
In-Reply-To: <176310@nixpkgs.nixlore.dev>
References: <176310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176310#issuecomment-1146702236
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not only is this annoying and not welcome, the proposed change has serious implications to how Poetry behaves in `nix-shell`.

It will leak dependencies via `$PYTHONPATH` resulting in incorrect environments.
