From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klipperscreen: init at 0.3.2
Date: Tue, 16 May 2023 05:38:26 +0000
Message-ID: <227389.c1549019359@nixpkgs.nixlore.dev>
In-Reply-To: <227389@nixpkgs.nixlore.dev>
References: <227389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227389#issuecomment-1549019359
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seemed to work in my brief testing. Feel free to propose any fixes you might have found! It's usually a good idea to check for an existing packaging effort before investing large amounts of effort in rolling your own.

yeah, you are right, and I am sorry for bursting without giving respect for your work :(

anyways, trying to run this gives me the following:
```
$ ./result/bin/KlipperScreen
Traceback (most recent call last):
  File "/nix/store/69v0klrb1w6vpkpxpm7pvjikqy13icx1-python3.10-KlipperScreen-0.3.2/bin/..KlipperScreen-wrapped-wrapped", line 6, in <module>
    from screen import main
ModuleNotFoundError: No module named 'screen'
```
