From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: set PHP_INI_SCAN_DIR only when not provided
Date: Sun, 13 Mar 2022 10:37:47 +0000
Message-ID: <157287.c1066072742@nixpkgs.nixlore.dev>
In-Reply-To: <157287@nixpkgs.nixlore.dev>
References: <157287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157287#issuecomment-1066072742
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@guillemcanal The issue solved by the revert is here: https://github.com/NixOS/nixpkgs/pull/125405#issuecomment-864958263. That issue shouldn't happen anymore, since the behavior of `--prefix` has changed to not duplicate items. The steps to reproduce the issue solved by the reverted commit are outlined in #109383.
