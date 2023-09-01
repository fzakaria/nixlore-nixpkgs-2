From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: disable tests on *all* 32-bit platforms
Date: Fri, 01 Sep 2023 08:19:02 +0000
Message-ID: <252718.r1606485469@nixpkgs.nixlore.dev>
In-Reply-To: <252718@nixpkgs.nixlore.dev>
References: <252718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252718#pullrequestreview-1606485469
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM!
```
~/nixpkgs (git)-[p/bind-tests-i686] % nix-build . --no-out-link -A pkgs.bind --system armv7l-linux
/nix/store/i9zyp3yh74ib35ph6rq98jdx3qh16gkg-bind-9.18.18
```

Reviewed-by: misuzu <misuzu@users.noreply.github.com>
