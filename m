From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helmsman: 3.6.7 -> 3.6.10
Date: Tue, 11 May 2021 08:18:12 +0000
Message-ID: <122532.c838051669@nixpkgs.nixlore.dev>
In-Reply-To: <122532@nixpkgs.nixlore.dev>
References: <122532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122532#issuecomment-838051669
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lynty is helm purposefully add to path of this with makeWrapper?

```
[nix-shell:~/.cache/nixpkgs-review/pr-122532]$ helmsman
_          _
| |        | |
| |__   ___| |_ __ ___  ___ _ __ ___   __ _ _ __
| '_ \ / _ \ | '_ ` _ \/ __| '_ ` _ \ / _` | '_ \
| | | |  __/ | | | | | \__ \ | | | | | (_| | | | |
|_| |_|\___|_|_| |_| |_|___/_| |_| |_|\__,_|_| |_| version: v3.6.10
A Helm-Charts-as-Code tool.

2021-05-11 10:16:01 INFO: cmd.Start: exec: "helm": executable file not found in $PATH
2021-05-11 10:16:01 CRITICAL: While checking helm version: exec: "helm": executable file not found in $PATH
```
