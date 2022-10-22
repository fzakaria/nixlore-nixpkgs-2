From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wordbook: init at unstable-2022-11-02
Date: Sat, 22 Oct 2022 17:44:54 +0000
Message-ID: <194581.c1287867746@nixpkgs.nixlore.dev>
In-Reply-To: <194581@nixpkgs.nixlore.dev>
References: <194581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194581#issuecomment-1287867746
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```shellsession
[nix-shell:~/.cache/nixpkgs-review/pr-194581]$ ./results/wordbook/bin/wordbook 
Traceback (most recent call last):
  File "/nix/store/29rqd0jhnzfinxm21gqp5bwnlk76272i-wordbook-unstable-2022-08-30/bin/.wordbook-wrapped", line 44, in <module>
    from wordbook.main import Application
  File "/nix/store/29rqd0jhnzfinxm21gqp5bwnlk76272i-wordbook-unstable-2022-08-30/share/wordbook/wordbook/main.py", line 9, in <module>
    gi.require_version("Gdk", "4.0")
  File "/nix/store/gwq3inwc86axcxb82jpwkzci3hjpw1xd-python3.10-pygobject-3.42.2/lib/python3.10/site-packages/gi/__init__.py", line 126, in require_version
    raise ValueError('Namespace %s not available' % namespace)
ValueError: Namespace Gdk not available
```
