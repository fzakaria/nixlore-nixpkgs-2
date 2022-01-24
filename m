From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pkgs.path: Avoid copying when used via flake
Date: Mon, 24 Jan 2022 20:59:30 +0000
Message-ID: <153594.c1020540842@nixpkgs.nixlore.dev>
In-Reply-To: <153594@nixpkgs.nixlore.dev>
References: <153594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153594#issuecomment-1020540842
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that this is still not a great solution. Indeed this will produce one of two different derivations depending on how the NixOS/Nixpkgs invocation was made. Perhaps the `filterSource` based invocation shouldn't be automatic? That will make the drvs reproducible again.
