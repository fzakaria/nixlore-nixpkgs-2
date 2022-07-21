From: "michaeladler" <michaeladler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE chromium based systems cannot attach files after sleep - report empty files everywhere
Date: Thu, 21 Jul 2022 07:27:45 +0000
Message-ID: <164685.c1191141224@nixpkgs.nixlore.dev>
In-Reply-To: <164685@nixpkgs.nixlore.dev>
References: <164685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164685#issuecomment-1191141224
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the bug report you linked is for Fedora, I would argue this is not a NixOS bug. This should be fixed upstream, wherever that it is (Chromium or KDE/QT). I wonder though if it might be locale related? Could you try with `LC_ALL=de_DE.utf8`? Also, what's the output of `locale -a`?
