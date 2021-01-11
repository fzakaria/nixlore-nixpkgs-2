From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qgpgme fails to build (failing test), blocking nixos-unstable
Date: Mon, 11 Jan 2021 15:57:01 +0000
Message-ID: <109009.c758041406@nixpkgs.nixlore.dev>
In-Reply-To: <109009@nixpkgs.nixlore.dev>
References: <109009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109009#issuecomment-758041406
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I gave it a quick look. The test failure of `libsForQt5.qgpgme` is indeed a regression from the most recent GnuPG update: 374e3033d18897d753e5d5f1e5c5849489dcca12.

Not sure though why it fails though (unfortunately I don't really have time to investigate this atm) and I didn't find any upstream issues or other reports of such failures so far (given that GnuPG 2.2.26 was released 2020-12-21 this regression might not affect (some/most) other Linux distributions).
