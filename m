From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-env can't list out paths for pkgsCross.*
Date: Sat, 13 Mar 2021 15:19:01 +0000
Message-ID: <116207.c798498634@nixpkgs.nixlore.dev>
In-Reply-To: <116207@nixpkgs.nixlore.dev>
References: <116207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116207#issuecomment-798498634
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think its because of the lack of splicing for perl-packages. Note however, that when that is fixed, other package sets will fail with the same issue.

cc @Ericson2314 

https://github.com/NixOS/nixpkgs/pull/104201
https://github.com/NixOS/nixpkgs/pull/105374
https://github.com/NixOS/rfcs/pull/83
