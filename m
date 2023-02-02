From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pillow: 9.3.0 -> 9.4.0
Date: Thu, 02 Feb 2023 02:41:34 +0000
Message-ID: <214060.c1413070682@nixpkgs.nixlore.dev>
In-Reply-To: <214060@nixpkgs.nixlore.dev>
References: <214060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214060#issuecomment-1413070682
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good on aarch64-darwin on master:

```
$ nix-build -A python3Packages.pillow
/nix/store/a1p11w4pzrk6hly5ynp47dwlaw18f0m6-python3.10-pillow-9.4.0
```
