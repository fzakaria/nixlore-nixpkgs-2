From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geeqie: 1.7.3 -> 2.0.1
Date: Wed, 01 Mar 2023 08:59:32 +0000
Message-ID: <186698.c1449616154@nixpkgs.nixlore.dev>
In-Reply-To: <186698@nixpkgs.nixlore.dev>
References: <186698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186698#issuecomment-1449616154
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Digging zombies here... That commit seemed to have updated the version without fixing the fetchFromGithub's sha256 ; making geeqie not updated in practice.

geeqie itself doesn't seem to include a version, but `/nix/store/wq054q6f4qypsn178z85zzgnrw9fff9q-geeqie-2.0.1/share/man/man1/geeqie.1.gz` says it's `1.7.2` which corresponds to the last time the hash was updated.

I'm not blaming anyone here (mistakes happen, and nix makes it easy to miss hash updates with old files in cache) but how did @r-ryantm 's bot, ofborg, onny, whatever build infra produces the cache all fall through that?

Build system changed with 2.0 I'll have a stab later
