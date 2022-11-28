From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python27: switch to ActiveState's fork for Python 2
Date: Mon, 28 Nov 2022 14:45:23 +0000
Message-ID: <203428.c1329230153@nixpkgs.nixlore.dev>
In-Reply-To: <203428@nixpkgs.nixlore.dev>
References: <203428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203428#issuecomment-1329230153
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A thread about trademark anda "Python 2.8" fork.
> 
> [naftaliharris/tauthon#47](https://github.com/naftaliharris/tauthon/issues/47)

`tauthon` is very much a different beast though. It add new features and even has a few breaking changes compared to Python 2.7, so it is pretty much not Python.

ActivateState's fork is just a few security fixes, no new features. It is not that much different from us shipping a few extra security patches with the exception of the add prefix to the version. If Python devs complain about it, I can happily patch the version out. Otherwise let's just keep it as-is.
