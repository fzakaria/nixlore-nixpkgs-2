From: "aaronArinder" <aaronArinder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] `rover` 0.5.1 -> 0.11.0, with darwin support
Date: Tue, 07 Feb 2023 21:31:27 +0000
Message-ID: <215180.c1421480575@nixpkgs.nixlore.dev>
In-Reply-To: <215180@nixpkgs.nixlore.dev>
References: <215180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215180#issuecomment-1421480575
X-GitHub-Login: aaronArinder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the `checkFlags` _should_ do the dirt (and it does it when running tests via `cargo`), but the problematic test seems to still run when doing a nix build; I'll look more into it tomorrow
