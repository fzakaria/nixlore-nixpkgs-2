From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter: add aarch64-darwin support
Date: Sun, 11 Dec 2022 17:48:20 +0000
Message-ID: <196133.c1345615453@nixpkgs.nixlore.dev>
In-Reply-To: <196133@nixpkgs.nixlore.dev>
References: <196133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196133#issuecomment-1345615453
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've changed everything execpt `linux` -> `x86_64-linux` since I think it is misleading to mark arch-independent code as `x86_64` and `aarch64`.

It is not. It is confusing to have `darwin` be arch-dependent and having `linux` be arch-independent.
