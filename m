From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-manager: 5.0.1 -> 5.1.1
Date: Mon, 08 May 2023 08:32:35 +0000
Message-ID: <228372.c1537968719@nixpkgs.nixlore.dev>
In-Reply-To: <228372@nixpkgs.nixlore.dev>
References: <228372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228372#issuecomment-1537968719
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for checking, @pinpox, I see that the `yubioath-flutter` derivation installs version 6.1.0, yet version [6.2.0](https://github.com/Yubico/yubioath-flutter/releases/tag/6.2.0) has been released and it includes an [update to yubikey-manager 5.1.0 in its dependencies](https://github.com/Yubico/yubioath-flutter/blob/1ab9eb9c7482c58a610a2bb2c3d4d20b11eae735/helper/pyproject.toml#L13).

I'm not sure how to best update `yubioath-flutter` from my macOS machine with nixpkgs, as `yubioath-flutter` seems to require linux.

What is a good path forward from here on?
