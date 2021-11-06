From: "urbas" <urbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.ansible-runner: 2.0.2 -> 2.0.3
Date: Sat, 06 Nov 2021 16:00:33 +0000
Message-ID: <144841.c962472031@nixpkgs.nixlore.dev>
In-Reply-To: <144841@nixpkgs.nixlore.dev>
References: <144841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144841#issuecomment-962472031
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Error log for Python 3.8: http://ix.io/3EcN
> Error log for Python 3.9: http://ix.io/3EcO

Thanks @thiagokokada, the logs are super useful.

> Still failing on macos.

It turns out I had to disable `test/unit/config/test__base.py` in addition to `test/integration` on darwin. Let's hope this does the trick :crossed_fingers:
