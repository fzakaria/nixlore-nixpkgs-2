From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kooha: 1.1.3 -> 1.2.0
Date: Tue, 18 May 2021 05:54:11 +0000
Message-ID: <123454.r661660522@nixpkgs.nixlore.dev>
In-Reply-To: <123454@nixpkgs.nixlore.dev>
References: <123454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123454#pullrequestreview-661660522
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Does not run for me:
```
❯ /nix/store/ab3lx3z93gh0i5bzb3ja4i9yf8fpz02g-kooha-1.2.0/bin/kooha                                                                                                                                                ~
Traceback (most recent call last):
  File "/nix/store/ab3lx3z93gh0i5bzb3ja4i9yf8fpz02g-kooha-1.2.0/bin/..kooha-wrapped-wrapped", line 45, in <module>
    from kooha import main
  File "/nix/store/ab3lx3z93gh0i5bzb3ja4i9yf8fpz02g-kooha-1.2.0/share/kooha/kooha/main.py", line 23, in <module>
    gi.require_version('Adw', '1')
  File "/nix/store/z7vp53wjr0ql63kg7440lsvvc9lk1kyq-python3.8-pygobject-3.40.1/lib/python3.8/site-packages/gi/__init__.py", line 126, in require_version
    raise ValueError('Namespace %s not available' % namespace)
ValueError: Namespace Adw not available
```
