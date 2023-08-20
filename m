From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pip: generate and install man pages
Date: Sun, 20 Aug 2023 20:11:40 +0000
Message-ID: <250398.r1585955982@nixpkgs.nixlore.dev>
In-Reply-To: <250398@nixpkgs.nixlore.dev>
References: <250398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250398#pullrequestreview-1585955982
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

1. The changes IMO should be split to separate commits:

```
python3.pkgs.scipy: use `pypaInstallHook` instead of `pipInstallHook`
python3.pkgs.sphinx-contrib-towncrier: init at 0.3.2a0
python3.pkgs.pip: install man pages
```

2. Why is this a draft? Changes look good overall.
