From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.sgp4: remove tox
Date: Wed, 16 Nov 2022 01:04:05 +0000
Message-ID: <201398.c1316116105@nixpkgs.nixlore.dev>
In-Reply-To: <201398@nixpkgs.nixlore.dev>
References: <201398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201398#issuecomment-1316116105
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When building:
```
python3.10-sgp4> running test
python3.10-sgp4> WARNING: Testing via this command is deprecated and will be removed in a future version. Users looking for a generic test entry point independent of test runner are encouraged to use tox.
```

Probably better to switch the check to use tox instead.
