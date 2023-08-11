From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchzip: cleanup and improve metrics
Date: Fri, 11 Aug 2023 13:48:39 +0000
Message-ID: <247527.c1674825620@nixpkgs.nixlore.dev>
In-Reply-To: <247527@nixpkgs.nixlore.dev>
References: <247527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247527#issuecomment-1674825620
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ping @SuperSandro2000 @hraban who edited pname logic before.

Note how `fetchurl` already does this part in https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchurl/default.nix#L135 completely ignoring the `name` in `fetchzip` when `pname` and `version` are set, so there's no need to duplicate that piece of code.
