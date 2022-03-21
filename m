From: "kradalby" <kradalby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headscale: 0.14.0 -> 0.15.0
Date: Mon, 21 Mar 2022 13:26:42 +0000
Message-ID: <165076.c1073896172@nixpkgs.nixlore.dev>
In-Reply-To: <165076@nixpkgs.nixlore.dev>
References: <165076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165076#issuecomment-1073896172
X-GitHub-Login: kradalby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Arguably if they're not using `1.18` features they should have kept `go.mod` to `1.17` and built in their CI with `1.18`

The upstream CI is using 1.18 (as in headscales). It has been upgraded to allow further development use generics.

> 
> If it builds and runs just fine we *could* leave it on `1.17` but I also haven't heard any issues in nixpkgs using 1.18 and it would be best to match the version specified in `go.mod`

So technically there is no changes that require 1.18 features in that tag, but the go.mod file has been updated to reflect 1.18.

Other than that, I suppose we can leave it at 1.17 since it does build, and deal with it in the next version, but it would misalign with upstream.
