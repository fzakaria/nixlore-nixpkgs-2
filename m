From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auditwheel: set meta.platforms
Date: Sat, 06 Nov 2021 22:00:55 +0000
Message-ID: <144681.r799479087@nixpkgs.nixlore.dev>
In-Reply-To: <144681@nixpkgs.nixlore.dev>
References: <144681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144681#pullrequestreview-799479087
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-env --option system x86_64-darwin -f /Users/thiagoko/.cache/nixpkgs-review/pr-144681/nixpkgs -qaP --xml --out-path --show-trace --meta
1 package removed:
auditwheel (†4.0.0)
```
