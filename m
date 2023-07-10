From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] groff: 1.22.4 -> 1.23.0
Date: Mon, 10 Jul 2023 21:51:45 +0000
Message-ID: <241870.c1629780258@nixpkgs.nixlore.dev>
In-Reply-To: <241870@nixpkgs.nixlore.dev>
References: <241870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241870#issuecomment-1629780258
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that `nix build 'github:NixOS/nixpkgs?ref=pull/241870/head#man-db'` builds without any errors for me on `aarch64-darwin`.

@reckenrode can you share more details on the failure on x86_64 and aarch64 linux or is it exactly the `cannot break line` error as reported by [trofi earlier](https://github.com/NixOS/nixpkgs/pull/241870#issuecomment-1627633412)?
