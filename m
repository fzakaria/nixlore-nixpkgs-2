From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openbangla-keyboard: init at 2.0.0
Date: Sun, 17 Jul 2022 20:49:46 +0000
Message-ID: <181871.r1041181534@nixpkgs.nixlore.dev>
In-Reply-To: <181871@nixpkgs.nixlore.dev>
References: <181871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181871#pullrequestreview-1041181534
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please follow the guidelines outlined in the [Qt section of the manual](https://nixos.org/manual/nixpkgs/stable/#sec-language-qt).

Notably:
- Don't use the top-level Qt `mkDerivation`, add `qtbase` and the wrapper hook manually.
- Put this in `all-packages`, not `qt5-packages`.
