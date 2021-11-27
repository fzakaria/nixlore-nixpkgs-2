From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: move overriden stdenv in closure
Date: Sat, 27 Nov 2021 08:40:22 +0000
Message-ID: <147544.c980525596@nixpkgs.nixlore.dev>
In-Reply-To: <147544@nixpkgs.nixlore.dev>
References: <147544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147544#issuecomment-980525596
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Haven't looked at this in depth, but thanks :)
> 
> Will this make #136804 unnecessary?

My solution does not add back `__bootPackages` and `__hatPackages`, so your fix is still probably relevant.
