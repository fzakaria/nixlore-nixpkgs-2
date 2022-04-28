From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [WIP] Update nodePackages with node2nix 1.10.0
Date: Thu, 28 Apr 2022 02:16:33 +0000
Message-ID: <146440.c1111666002@nixpkgs.nixlore.dev>
In-Reply-To: <146440@nixpkgs.nixlore.dev>
References: <146440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146440#issuecomment-1111666002
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm wondering why `node2nix` even on master of nixpkgs ([a5774e7](https://github.com/NixOS/nixpkgs/commit/a5774e76bb8c3145eac524be62375c937143b80c)) is still `1.9.0` even though it claims to be `1.10.0`.

That's because of the override in [`pkgs/development/node-packages/default.nix`](https://github.com/NixOS/nixpkgs/blob/2627bb20f913f1b3a982758383f7dd3192c7f47f/pkgs/development/node-packages/default.nix#L248).
