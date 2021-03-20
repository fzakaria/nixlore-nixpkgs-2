From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages: recurse into all ocamlPackages sets
Date: Sat, 20 Mar 2021 14:06:10 +0000
Message-ID: <115246.c803353032@nixpkgs.nixlore.dev>
In-Reply-To: <115246@nixpkgs.nixlore.dev>
References: <115246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115246#issuecomment-803353032
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann and I talked about this on IRC a bit.  I think this is the answer: build all of the packages and all of the compilers, but stop carrying around so many compilers: nixpkgs shouldn't carry around old software without a highly compelling reason. Users of old compilers can get old copies of nixpkgs, or re-package the expression themselves, or another project could create a Nix expression to get old versions of ocaml.
