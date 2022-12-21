From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-monitored: init + nixos module
Date: Wed, 21 Dec 2022 23:47:13 +0000
Message-ID: <207108.c1362226097@nixpkgs.nixlore.dev>
In-Reply-To: <207108@nixpkgs.nixlore.dev>
References: <207108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207108#issuecomment-1362226097
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like this a lot, but I feel it should be kept outside `nixpkgs` and packaged like any other C++ program.

If you like, I'm happy to help you get a repo in `nix-community` to host this code.

I'm generally against non-packaging code living in nixpkgs because the repo is already too large as it is, and it can be surprising for the source to live inside nixpkgs for users.

This is a non-blocking objection.
