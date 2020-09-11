From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mathematica 12.1.1 is broken
Date: Fri, 11 Sep 2020 05:02:50 +0000
Message-ID: <96490.c690874930@nixpkgs.nixlore.dev>
In-Reply-To: <96490@nixpkgs.nixlore.dev>
References: <96490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96490#issuecomment-690874930
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl I reckon the real problem lies here, because it should not have built with patchelf failing in the first place.

https://github.com/NixOS/nixpkgs/blob/9e7d5d9af47a1f939543483cb9fc58b2c933c9c0/pkgs/applications/science/math/mathematica/default.nix#L112-L114

@aristidb
