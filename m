From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages: recurse into all ocamlPackages sets
Date: Sat, 06 Mar 2021 16:26:44 +0000
Message-ID: <115246.c791982228@nixpkgs.nixlore.dev>
In-Reply-To: <115246@nixpkgs.nixlore.dev>
References: <115246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115246#issuecomment-791982228
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no idea how much time it takes to build ocaml packages. With Python we also do not build packages for all interpreters because of the resources it takes. The Python set is significantly larger though, and many packages are used within Nixpkgs as well. How long does it take to build the whole ocaml set on say a quad core machine? Be reasonable.

>  The current situation where you have to compile the 4.12 and 4.11 compiler yourself
is just not acceptable in my opinion.

There is a difference between building only the compilers, and building the entire package sets. Building the compilers seems more reasonable. 

This PR causes 5000+ (re)builds. If these are 5000+ new builds, then I am against this change.
