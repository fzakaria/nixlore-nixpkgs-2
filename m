From: "dixslyf" <dixslyf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-cursors: unstable-2022-08-23 -> 0.2.0
Date: Sun, 25 Dec 2022 07:16:45 +0000
Message-ID: <207094.c1364637559@nixpkgs.nixlore.dev>
In-Reply-To: <207094@nixpkgs.nixlore.dev>
References: <207094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207094#issuecomment-1364637559
X-GitHub-Login: dixslyf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what if we copy over only what's needed, eg, an argument that could be `{ flavour ? "mocha", accent ? "blue"}`, so that the user can override the package and set these?

I think that would make it harder for users to figure out how to change the variant. They would have to look into the package source to know which arguments to override. With a multiple-output derivation, at least https://search.nixos.org will show the list of outputs as a hint.
