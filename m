From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/wrappers: use musl rather than glibc and explicitly unset insecure env vars
Date: Wed, 04 Oct 2023 19:17:37 +0000
Message-ID: <259039.c1747493821@nixpkgs.nixlore.dev>
In-Reply-To: <259039@nixpkgs.nixlore.dev>
References: <259039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259039#issuecomment-1747493821
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> All wrappers now segfault on startup on my system.

Sorry, pushed a broken version.

> We could grab sysdeps/generic/unsecvars.h from glibc and use that directly, rather than hardcoding the list here.

Done.
