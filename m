From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: 2.0.2 -> 2.0.7, eliminate risky alias scheme
Date: Thu, 24 Sep 2020 20:14:23 +0000
Message-ID: <94913.c698565239@nixpkgs.nixlore.dev>
In-Reply-To: <94913@nixpkgs.nixlore.dev>
References: <94913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94913#issuecomment-698565239
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I'm all up to discarding old aliases (https://github.com/NixOS/nixpkgs/pull/89264 & https://github.com/NixOS/nixpkgs/pull/88714). But, I think in this case you don't have a choice but keep some kind of alias, to keep packages from failing to build. Quoting @7c6f434c 's commit message:
>
>```
>sbcl: reinstate 2.0.0; add sbcl_2_0_1 for 2.0.1
>
>2.0.1 is too fresh for current Quicklisp (for example, CFFI fails)
>```

To be fair, maybe rerunning full Quicklisp update will give us versions that survive 2.0.7 no worse than the current ones work with 2.0.1. I hope so, but I fail to get around to checking it…
