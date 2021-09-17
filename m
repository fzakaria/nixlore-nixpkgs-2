From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] orjson: init at 3.6.3
Date: Fri, 17 Sep 2021 17:09:30 +0000
Message-ID: <137969.c921951574@nixpkgs.nixlore.dev>
In-Reply-To: <137969@nixpkgs.nixlore.dev>
References: <137969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137969#issuecomment-921951574
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darwin ofborg failed with this error, i'm doing a rebuild
```
warning: ignoring the user-specified setting 'restrict-eval', because it is a restricted setting and you are not a trusted user
warning: unable to download 'https://cache.nixos.org/7f883ccy0k4d891mq52v0jxngj8yb6wk.narinfo': Couldn't resolve host name (6); retrying in 341 ms
warning: unable to download 'https://cache.nixos.org/7f883ccy0k4d891mq52v0jxngj8yb6wk.narinfo': Couldn't resolve host name (6); retrying in 607 ms
warning: unable to download 'https://cache.nixos.org/7f883ccy0k4d891mq52v0jxngj8yb6wk.narinfo': Couldn't resolve host name (6); retrying in 1374 ms
warning: unable to download 'https://cache.nixos.org/7f883ccy0k4d891mq52v0jxngj8yb6wk.narinfo': Couldn't resolve host name (6); retrying in 2556 ms
error: unable to download 'https://cache.nixos.org/7f883ccy0k4d891mq52v0jxngj8yb6wk.narinfo': Couldn't resolve host name (6)
```
@ofborg build python3Packages.orjson
