From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.25.2 -> 0.26.2
Date: Mon, 19 Sep 2022 16:15:52 +0000
Message-ID: <191899.c1251238725@nixpkgs.nixlore.dev>
In-Reply-To: <191899@nixpkgs.nixlore.dev>
References: <191899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191899#issuecomment-1251238725
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fix an issue where notification identifiers were not sanitized leading to code execution if the user clicked on a notification popup from a malicious source. Thanks to Carter Sande for discovering this vulnerability.

that's unnerving, and sounds like it might need a backport to stable (currently on 0.25.2, I can't see any breaking changes since then, but "Deprecate the `adjust_baseline`, `adjust_line_height` and `adjust_column_width` options in favor of `modify_font`" sounds potentially problematic)
