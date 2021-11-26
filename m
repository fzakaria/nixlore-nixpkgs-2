From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: Disable bash tracing
Date: Fri, 26 Nov 2021 13:28:28 +0000
Message-ID: <147498.c979978803@nixpkgs.nixlore.dev>
In-Reply-To: <147498@nixpkgs.nixlore.dev>
References: <147498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147498#issuecomment-979978803
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's probably easier to opt in than to opt out because one can just do:
```
script = lib.mkBefore ''
  set -x
'';
```
This is not possible the other way around
