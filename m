From: "supermarin" <supermarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] age-plugin-yubikey: 0.3.2 -> 0.3.3
Date: Sun, 12 Feb 2023 02:58:35 +0000
Message-ID: <215840.c1426929024@nixpkgs.nixlore.dev>
In-Reply-To: <215840@nixpkgs.nixlore.dev>
References: <215840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215840#issuecomment-1426929024
X-GitHub-Login: supermarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is how fixed output derivations work. If you already have the store path corresponding to the hash, the build would not be attempted, thus there would be no failures.

Yeah I get that, but was expecting that nix hashes more than the sha256 field (at lest  url + sha256).
In any case, thanks for the pointer. Both hashes are updated correctly now in the PR
