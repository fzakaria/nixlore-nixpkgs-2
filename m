From: "codyps" <codyps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] f3: fix build on darwin
Date: Sun, 16 Oct 2022 00:34:35 +0000
Message-ID: <194312.c1279859615@nixpkgs.nixlore.dev>
In-Reply-To: <194312@nixpkgs.nixlore.dev>
References: <194312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194312#issuecomment-1279859615
X-GitHub-Login: codyps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM if parted is only required for linux (not darwin) the optional with isDarwin is fine. 👍

Yes, that is the case. The `f3` default.nix already limits what executables are built with an isDarwin check to ones that don't need parted.
