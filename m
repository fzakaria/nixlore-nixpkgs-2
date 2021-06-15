From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant: make parse-requirements.py print the percentage of supported components
Date: Tue, 15 Jun 2021 11:26:51 +0000
Message-ID: <126930.c861418217@nixpkgs.nixlore.dev>
In-Reply-To: <126930@nixpkgs.nixlore.dev>
References: <126930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126930#issuecomment-861418217
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now the output is
```
$ mypy --ignore-missing-imports ./pkgs/servers/home-assistant/parse-requirements.py
Success: no issues found in 1 source file
Generating component-packages.nix for version 2021.6.4
         Outdated dependencies
┏━━━━━━━━━━━━━━━┳━━━━━━━━━━━━┳━━━━━━━━┓
┃ Package       ┃ Current    ┃ Wanted ┃
┡━━━━━━━━━━━━━━━╇━━━━━━━━━━━━╇━━━━━━━━┩
│ numpy         │ 1.20.2     │ 1.20.3 │
│ pydroid-ipcam │ 2021-06-01 │ 0.8    │
│ pyotgw        │ 2021-03-25 │ 1.1b1  │
│ sqlalchemy    │ 1.3.23     │ 1.4.13 │
└───────────────┴────────────┴────────┘
646 / 994 components supported, i.e. 64.99%
```
Should the table be below the number of supported components?
