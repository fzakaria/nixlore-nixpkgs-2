From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] visualvm: 2.0.6 -> 2.0.7
Date: Thu, 29 Apr 2021 01:28:21 +0000
Message-ID: <121068.c828884289@nixpkgs.nixlore.dev>
In-Reply-To: <121068@nixpkgs.nixlore.dev>
References: <121068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121068#issuecomment-828884289
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please take a look at why the substitution fails:

```
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin/${awk}' doesn't match anything in file 'platform/lib/nbexec'
Near pkgs/development/tools/java/visualvm/default.nix:37:0:
```
