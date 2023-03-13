From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] got: 0.83 -> 0.86
Date: Mon, 13 Mar 2023 05:38:55 +0000
Message-ID: <220891.c1465545094@nixpkgs.nixlore.dev>
In-Reply-To: <220891@nixpkgs.nixlore.dev>
References: <220891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220891#issuecomment-1465545094
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've applied the patch as you requested, @wahjava.

What are your thoughts on gating the darwin patch in [libbsd](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/libbsd/default.nix#L25) with `lib.optional stdenv.isDarwin`?
