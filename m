From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nifi: 1.16.0 -> 1.16.1
Date: Sun, 01 May 2022 20:55:26 +0000
Message-ID: <171015.c1114332948@nixpkgs.nixlore.dev>
In-Reply-To: <171015@nixpkgs.nixlore.dev>
References: <171015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171015#issuecomment-1114332948
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confused. I get:

```
$ nix-build . -A nifi.tests
trace: warning: Please do not disable HTTPS mode in production. In this mode, access to the nifi is opened without authentication.

error: value is a set while a string was expected

       at /home/bob/.cache/nixpkgs-review/pr-171015-2/nixpkgs/lib/strings.nix:257:5:

          256|   hasInfix = infix: content:
          257|     builtins.match ".*${escapeRegex infix}.*" content != null;
             |     ^
          258|
(use '--show-trace' to show detailed location information)
```
