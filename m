From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] birdtray: fix qttranslations path
Date: Tue, 16 Jun 2020 08:55:14 +0000
Message-ID: <90585.c644631222@nixpkgs.nixlore.dev>
In-Reply-To: <90585@nixpkgs.nixlore.dev>
References: <90585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90585#issuecomment-644631222
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn’t work on wayland anyway, neither with, nor without the patch :)
I always test with `env QT_QPA_PLATFORM= WAYLAND_DISPLAY= birdtray` there.

Ah, I didn’t know about `-l`. I also get `Failed to load translation for de_DE` but it still displays everything in german (without the patch), so I guess it fails to load translations that are used somewhere else?
