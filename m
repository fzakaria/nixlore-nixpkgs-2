From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] callCabal2nix: detect invalid names and print a good error
Date: Sun, 11 Apr 2021 11:03:07 +0000
Message-ID: <119123.c817288742@nixpkgs.nixlore.dev>
In-Reply-To: <119123@nixpkgs.nixlore.dev>
References: <119123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119123#issuecomment-817288742
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related, https://github.com/NixOS/cabal2nix/issues/472

But we should stop this happening at all because it could probably allow further frustrating to debug breakages if we allow bad names.
