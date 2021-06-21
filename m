From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php/generic: Allow to extend PHP_INI_SCAN_DIR
Date: Mon, 21 Jun 2021 14:03:15 +0000
Message-ID: <125405.c865058695@nixpkgs.nixlore.dev>
In-Reply-To: <125405@nixpkgs.nixlore.dev>
References: <125405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125405#issuecomment-865058695
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, right, I believe this was actually the reason we went with `--set` instead of `--prefix` to begin with. I think it causes more issues than i solves and should be reverted until we have a better solution.
