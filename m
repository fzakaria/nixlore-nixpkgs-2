From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: add PGO support
Date: Mon, 12 Jul 2021 08:46:15 +0000
Message-ID: <129503.c878092031@nixpkgs.nixlore.dev>
In-Reply-To: <129503@nixpkgs.nixlore.dev>
References: <129503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129503#issuecomment-878092031
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently compiling your newest head (LLVM11, Rustc 1.51) but I'm still seeing lots of `Function control flow change detected (hash mismatch)` in the log.

I don't think there's too much overhead in keeping a slightly older version of rustc around that sits between two we need to support anyways or ist rustc prone to breaking often?
