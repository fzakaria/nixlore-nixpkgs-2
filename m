From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.hy: 0.26.0 -> 0.27.0; python310Packages.hyrule: 0.3.0 -> 0.4.0
Date: Wed, 09 Aug 2023 20:48:06 +0000
Message-ID: <248194.r1570527081@nixpkgs.nixlore.dev>
In-Reply-To: <248194@nixpkgs.nixlore.dev>
References: <248194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248194#pullrequestreview-1570527081
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
$ nix shell github:NixOS/nixpkgs/pull/248194/head#python3Packages.hyrule -c hy -c "(import hyrule) (print hyrule)"
<module 'hyrule' from '/nix/store/vh869vylnnygwfz23w515fnp3knbkqkn-python3.10-hy-0.27.0-env/lib/python3.10/site-packages/hyrule/__init__.py'>
```

Reviewed-by: nagy <nagy@users.noreply.github.com>
