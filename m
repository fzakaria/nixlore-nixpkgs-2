From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arcanist: copy directly from $PWD to pick up any applied patches
Date: Mon, 24 Aug 2020 12:58:18 +0000
Message-ID: <95879.c679110520@nixpkgs.nixlore.dev>
In-Reply-To: <95879@nixpkgs.nixlore.dev>
References: <95879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95879#issuecomment-679110520
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I just understood the objective of this diff: to make `.override` work with a `patches`. If this is correct, maybe run `make clean` / `make mrproper` or similar for arcanist, and/or `rm` uninteresting files, before running the `cp`?
