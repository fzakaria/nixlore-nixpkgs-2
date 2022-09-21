From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.happy-eyeballs: 0.1.3 -> 0.3.0
Date: Wed, 21 Sep 2022 18:14:11 +0000
Message-ID: <180724.c1254061478@nixpkgs.nixlore.dev>
In-Reply-To: <180724@nixpkgs.nixlore.dev>
References: <180724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180724#issuecomment-1254061478
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I went through the modules and compared to opam so now it should be fine @superherointj

Not opam. But what is actually used. Check META file for propagated dependencies and exclude dependencies that are already propagated by some other dependency.

@vbgl Do you agree dependencies that are already propagated by some other package dependency should not be included?
