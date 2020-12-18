From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages: add ppxlib 0.20.0 and split ppxlib versions into different attrs
Date: Fri, 18 Dec 2020 20:25:04 +0000
Message-ID: <106350.c748302089@nixpkgs.nixlore.dev>
In-Reply-To: <106350@nixpkgs.nixlore.dev>
References: <106350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106350#issuecomment-748302089
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the `janeStreet` update being merged, I'll have to redo this PR. I originally split up the attributes because I felt like the dependencies of the version differed too much, but I think its possible to squeeze a > 0.16 version into the extended `param` approach we have now.

I'll try that when I try to update `cstruct` to 6.0.0…
