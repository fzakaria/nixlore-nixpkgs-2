From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flask-basicauth: init at 0.2.0
Date: Sat, 06 Aug 2022 00:44:30 +0000
Message-ID: <185090.c1207108553@nixpkgs.nixlore.dev>
In-Reply-To: <185090@nixpkgs.nixlore.dev>
References: <185090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185090#issuecomment-1207108553
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests *were* being ran automatically via the setuptools check setup hook, which is added automatically.

However, I believe the reason that `unittest` is recommended over it is the following warning:
```
WARNING: Testing via this command is deprecated and will be removed in a future version. Users looking for a generic test entry point independent of test runner are encouraged to use tox.
```

(@mweinelt can correct me if I'm wrong, which I very much may well be.)
