From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] baserow: unbreak the backend
Date: Tue, 30 Aug 2022 11:50:25 +0000
Message-ID: <188872.c1231558420@nixpkgs.nixlore.dev>
In-Reply-To: <188872@nixpkgs.nixlore.dev>
References: <188872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188872#issuecomment-1231558420
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ ./result/bin/baserow
Traceback (most recent call last):
  File "/home/hexa/git/nixos/master/./result/bin/baserow", line 2, in <module>
    from baserow.manage import main
ModuleNotFoundError: No module named 'baserow'
```
I'm guessing the executable needs to be wrapped with the PYTHONPATH.
