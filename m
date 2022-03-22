From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hicolor-icon-theme: replace name with pname&version
Date: Tue, 22 Mar 2022 17:34:45 +0000
Message-ID: <165275.c1075428251@nixpkgs.nixlore.dev>
In-Reply-To: <165275@nixpkgs.nixlore.dev>
References: <165275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165275#issuecomment-1075428251
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get one error that might be unrelated to this change.

```
error: attribute 'terminal' missing

       at /home/davidak/.cache/nixpkgs-review/pr-165275/build.nix:920:9:

          919|         xfce."ristretto"
          920|         xfce."terminal"
             |         ^
          921|         xfce."thunar"
(use '--show-trace' to show detailed location information)
```
