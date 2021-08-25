From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxPython: 4.1.0 -> 4.1.1
Date: Wed, 25 Aug 2021 11:39:03 +0000
Message-ID: <135607.c905422440@nixpkgs.nixlore.dev>
In-Reply-To: <135607@nixpkgs.nixlore.dev>
References: <135607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135607#issuecomment-905422440
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Adding `autoPatchelfHook` to `nativeBuildInputs` fix this problem. I don't know if this is the better thing to do. Other option, I think, is use patchelf to set rpath to `$ORIGIN` to the problematic elf files.

Manually patch it or even better build from source which I think is the right choice here.
