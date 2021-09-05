From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-21.05] python3Packages.pillow: 8.3.1 -> 8.3.2
Date: Sun, 05 Sep 2021 17:11:29 +0000
Message-ID: <136770.c913192469@nixpkgs.nixlore.dev>
In-Reply-To: <136770@nixpkgs.nixlore.dev>
References: <136770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136770#issuecomment-913192469
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a pyroma self-check, where pyroma is complaining

```
E             +  ['Some of your classifiers are not standard classifiers:\n'
E             +   'Programming Language :: Python :: 3.10'],
```

Guessing the older version of `pyroma` in 21.05 just doesn't know about python 3.10. Will disable it.
