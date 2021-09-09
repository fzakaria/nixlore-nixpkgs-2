From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv unpacker cannot unpack .nar, .nar.gz, nar.xz
Date: Thu, 09 Sep 2021 07:49:04 +0000
Message-ID: <136931.c915847611@nixpkgs.nixlore.dev>
In-Reply-To: <136931@nixpkgs.nixlore.dev>
References: <136931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136931#issuecomment-915847611
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't address the reason for a setup hook over stdenv. Stdenv doesn't depend on Nix and should remain as small as feasible for bootstrapping reasons. (Of course stdenv requires Nix to be useful, but that is not the kind of dependency that's relevant here, because the sandbox cannot access the Nix that created the sandbox for hermeticity reasons)
