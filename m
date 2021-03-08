From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.ctypes: 0.17.1 -> 0.18.0
Date: Mon, 08 Mar 2021 18:55:30 +0000
Message-ID: <115290.c792991511@nixpkgs.nixlore.dev>
In-Reply-To: <115290@nixpkgs.nixlore.dev>
References: <115290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115290#issuecomment-792991511
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ocamlPackages.torch` is broken on master as well, seems to be a fairly recent breakage as well. Currently bisecting to find out what happened, but this is gonna take a while if I'm gonna hit more `pytorch` rebuilds…

As of c307a8c, 4.07 `sodium` builds again.
