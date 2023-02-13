From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: fix autopatching toolchains
Date: Mon, 13 Feb 2023 19:05:02 +0000
Message-ID: <216142.c1428497347@nixpkgs.nixlore.dev>
In-Reply-To: <216142@nixpkgs.nixlore.dev>
References: <216142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216142#issuecomment-1428497347
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe I'm missing something, but what's stopping us from just doing:
> ```nix
>   nativeBuildInputs = [ makeWrapper autoPatchelfHook ];
> ```

macOS executables aren't in ELF format, so `autoPatchelfHook` doesn't apply.
