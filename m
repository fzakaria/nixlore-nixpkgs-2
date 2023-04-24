From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc/stdenv/meta.chapter.md: explain difference between broken and badPlatforms
Date: Mon, 24 Apr 2023 06:17:27 +0000
Message-ID: <225272.c1519450785@nixpkgs.nixlore.dev>
In-Reply-To: <225272@nixpkgs.nixlore.dev>
References: <225272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225272#issuecomment-1519450785
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The commits in this PR don't follow the commit format in https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
```
(pkg-name | nixos/<module>):
```
Neither of these applies to documentation updates (except for a few cases where the commit updates the documentation about a specific package or module).

Based on reviewing the commit history, most people seem to be using
```
path/to/modified-file.ext: description
```
so I followed that convention.

Do you have a different recommendation?
