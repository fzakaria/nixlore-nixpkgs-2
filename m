From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chickenPackages.egg2nix: fix build on aarch64-darwin
Date: Mon, 24 Oct 2022 12:37:03 +0000
Message-ID: <197448.c1288970870@nixpkgs.nixlore.dev>
In-Reply-To: <197448@nixpkgs.nixlore.dev>
References: <197448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197448#issuecomment-1288970870
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks okay to me, but is there a reason we can't have the darwin stdenv do `autoSignDarwinBinariesHook` by default?  It seems crazy to make it opt-in.
