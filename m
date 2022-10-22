From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] splice.nix: start to remove xorg special casing
Date: Sat, 22 Oct 2022 06:04:07 +0000
Message-ID: <195721.c1287641577@nixpkgs.nixlore.dev>
In-Reply-To: <195721@nixpkgs.nixlore.dev>
References: <195721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195721#issuecomment-1287641577
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should not we rather dissolve the `xorg` package set into top-level? Now that the packages no longer update in lock-step I do not see much of a point in separating them.
