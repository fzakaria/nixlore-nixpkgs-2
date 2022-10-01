From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbpf: 0.8.1 -> 1.0.1
Date: Sat, 01 Oct 2022 23:34:24 +0000
Message-ID: <193996.c1264508493@nixpkgs.nixlore.dev>
In-Reply-To: <193996@nixpkgs.nixlore.dev>
References: <193996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193996#issuecomment-1264508493
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I hope it'll deal with having both versions  ...

Should be fine with "Path Pin", if not you could add `# nixpkgs-update: no auto update` somewhere in the 0.8 file and the bot will skip it.

https://ryantm.github.io/nixpkgs-update/nixpkgs-maintainer-faq/#nixpkgs-maintainer-faq

https://github.com/NixOS/nixpkgs/blob/5e2ce525446f84dfc8b117bc814e6a86ed5bfc53/pkgs/development/libraries/sqlite/default.nix#L22
