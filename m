From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kodi's urllib3 might be vulnerable to CVE-2021-33503
Date: Sat, 04 Jun 2022 21:15:02 +0000
Message-ID: <176270.c1146686560@nixpkgs.nixlore.dev>
In-Reply-To: <176270@nixpkgs.nixlore.dev>
References: <176270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176270#issuecomment-1146686560
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-shell maintainers/scripts/update.nix --argstr package kodiPlugins.urllib3

Going to be running update for following packages:
 - kodi-urllib3-1.26.4+matrix.1

Press Enter key to continue...

Running update for:
 - kodi-urllib3-1.26.4+matrix.1: UPDATING ...
 - kodi-urllib3-1.26.4+matrix.1: DONE.

Packages updated!
```
Doesn't change anything.
