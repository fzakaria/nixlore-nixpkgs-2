From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-manager: 5.0.1 -> 5.1.1
Date: Mon, 08 May 2023 11:01:15 +0000
Message-ID: <228372.c1538178366@nixpkgs.nixlore.dev>
In-Reply-To: <228372@nixpkgs.nixlore.dev>
References: <228372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228372#issuecomment-1538178366
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for merging, @Lassulus, much appreciated!

Unfortunately I cannot test yubioath-flutter as it requires Linux and I don't have that setup currently.

My idea would be to update the yubioath-flutter package to 6.2.0 and patch [`helper/pyproject.toml`](https://github.com/Yubico/yubioath-flutter/tree/1ab9eb9c7482c58a610a2bb2c3d4d20b11eae735/helper), so that it depends on yubikey-manager 5.1.1 instead of 5.1.0.

Does this sound reasonable to you?
