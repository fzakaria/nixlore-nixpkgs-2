From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ppxlib: add ppxlib 0.20.0
Date: Sat, 26 Dec 2020 11:26:05 +0000
Message-ID: <107248.c751346495@nixpkgs.nixlore.dev>
In-Reply-To: <107248@nixpkgs.nixlore.dev>
References: <107248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107248#issuecomment-751346495
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Originally I thought that adding another version is necessary for cstruct 6.0.0 which depends on ppxlib >= 0.16.0, but you are right, an update needs to be attempted instead: If `ppx_sexp_conv` and `ppx_cstruct` depend on different `ppxlib` versions the `ppx_cstruct` build fails unfortunately.
