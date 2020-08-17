From: "maxxk" <maxxk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pylint-django: 2.1.0 -> 2.3.0, run tests
Date: Mon, 17 Aug 2020 17:18:09 +0000
Message-ID: <95672.c675005688@nixpkgs.nixlore.dev>
In-Reply-To: <95672@nixpkgs.nixlore.dev>
References: <95672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95672#issuecomment-675005688
X-GitHub-Login: maxxk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! 

Prospector is broken due to `pyflakes` and `astroid` version mismatch.
Current version of prospector (1.3.0) requires `astroid == 2.4.1`, nixpkgs has 2.4.2, so unfortunately we can't update yet.
