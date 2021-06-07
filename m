From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/test-driver: Run commands with pipefail set
Date: Mon, 07 Jun 2021 17:49:53 +0000
Message-ID: <125683.c856140049@nixpkgs.nixlore.dev>
In-Reply-To: <125683@nixpkgs.nixlore.dev>
References: <125683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125683#issuecomment-856140049
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, yeah, the error log at https://hydra.nixos.org/jobset/nixos/trunk-combined#tabs-errors contains lots of
```
warning: error: SQLite database '/nix/var/nix/db/db.sqlite' is busy
```
errors, but also ends with the rather cryptic
```
error: [json.exception.type_error.302] type must be string, but is null
```
so, maybe one of those is the culprit?
