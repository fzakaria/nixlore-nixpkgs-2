From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Create a generic property testing framework
Date: Mon, 30 Jan 2023 22:21:42 +0000
Message-ID: <212858.c1409443479@nixpkgs.nixlore.dev>
In-Reply-To: <212858@nixpkgs.nixlore.dev>
References: <212858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212858#issuecomment-1409443479
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While this was interesting to create, and `awk` is a surprisingly good language (except the lack of local variables), the proper way to do this is to have stable language bindings for e.g. Python. For this there's already https://github.com/Mic92/pythonix, but that was archived due to requiring too much maintenance (since it relied on the unstable Nix library interface).

I updated pythonix to the latest Nix version [in this fork's commit](https://github.com/tweag/pythonix/commit/90ecfbed4a670cabcb53a36bbfc1da05e7864abb), but I'm considering upstreaming those bindings to Nix, such that they don't need to be maintained independently anymore.
