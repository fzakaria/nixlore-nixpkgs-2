From: "fare" <fare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Pop, object system with multiple-inheritance for nix
Date: Mon, 12 Jul 2021 23:19:36 +0000
Message-ID: <116275.c878661164@nixpkgs.nixlore.dev>
In-Reply-To: <116275@nixpkgs.nixlore.dev>
References: <116275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116275#issuecomment-878661164
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose the chicken-and-egg issue is that I was trying to extract pop from the self value of gerbil-support, rather than from its super value. That could be solved that way. OR, just like I have a top-level entry for gerbil-support, I could have a top-level entry for POP, or a lib entry for it, pointing to the gerbil directory.
