From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] systems/architecture: bump default architecture to x86-64-v2
Date: Fri, 27 Jan 2023 07:12:28 +0000
Message-ID: <202526.c1406109879@nixpkgs.nixlore.dev>
In-Reply-To: <202526@nixpkgs.nixlore.dev>
References: <202526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202526#issuecomment-1406109879
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About the question with the bootstrapping `-march`,[ this commit](https://github.com/NixOS/nixpkgs/commit/e8914d22114cfc9f042937f6e578cab4ed16dd62) add the microarchitectures also to the cc-wrapper logic (which is not a bad idea anyways), and that seems to solve the bootstrapping issue on my setup. 
I am currently building some x86-64-v3 to play around. Before i had a commit which removed the `-march` and `-mtune` from the boostrapping phase, but i wasnt really happy with that. 

edit: That commit should then possibly best go to #208398 as thats basically support for having the microarchitectures available, while here we are discussing of changing the default (which are on my opinion two stories), supporting that should be a thing anyways.
