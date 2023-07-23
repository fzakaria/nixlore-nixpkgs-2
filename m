From: "imlonghao" <imlonghao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] borgmatic: 1.7.15 -> 1.8.0
Date: Sun, 23 Jul 2023 12:56:57 +0000
Message-ID: <244795.c1646834155@nixpkgs.nixlore.dev>
In-Reply-To: <244795@nixpkgs.nixlore.dev>
References: <244795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244795#issuecomment-1646834155
X-GitHub-Login: imlonghao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> #721: Remove configuration sections ("location:", "storage:", "hooks:" etc.), while still keeping
deprecated support for them. Now, all options are at the same level, and you don't need to worry
about commenting/uncommenting section headers when you change an option (if you remove your
sections first).

The `location` section is deprecated, maybe we should also update the options?

https://github.com/NixOS/nixpkgs/blob/bc07f0a/nixos/modules/services/backup/borgmatic.nix#L11
