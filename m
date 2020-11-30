From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruffle: init at nightly-2020-11-30
Date: Mon, 30 Nov 2020 15:12:32 +0000
Message-ID: <105433.c735845787@nixpkgs.nixlore.dev>
In-Reply-To: <105433@nixpkgs.nixlore.dev>
References: <105433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105433#issuecomment-735845787
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does not build on darwin:

```
error: Package ‘alsa-lib-1.2.3’ in /Users/user/.cache/nixpkgs-review/pr-105433/nixpkgs/pkgs/os-specific/linux/alsa-lib/default.nix:31 is not supported on ‘x86_64-darwin’, refusing to evaluate.
```
