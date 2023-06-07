From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onlykey: 5.3.4 -> 5.5.0 and use NodeJS-18
Date: Wed, 07 Jun 2023 09:25:32 +0000
Message-ID: <236329.c1580292218@nixpkgs.nixlore.dev>
In-Reply-To: <236329@nixpkgs.nixlore.dev>
References: <236329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236329#issuecomment-1580292218
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
[...]
       error: attribute 'nodejs-18_x' missing

       at /home/fab/.cache/nixpkgs-review/pr-236416/nixpkgs/pkgs/tools/security/onlykey/onlykey.nix:5:48:

            4|     inherit system;
            5|   }, system ? builtins.currentSystem, nodejs ? pkgs."nodejs-18_x"}:
```
