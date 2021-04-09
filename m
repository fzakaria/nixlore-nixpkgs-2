From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yquake2: 7.43 -> 7.45
Date: Fri, 09 Apr 2021 09:52:16 +0000
Message-ID: <115724.c816566869@nixpkgs.nixlore.dev>
In-Reply-To: <115724@nixpkgs.nixlore.dev>
References: <115724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115724#issuecomment-816566869
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115724` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- yquake2

I guess I need data files for this I don't have, but binaries at least execute. Though `yquake2` without args seems to look for dylibs in the wrong place, but maybe that behaviour is the same as before (or even expected).
