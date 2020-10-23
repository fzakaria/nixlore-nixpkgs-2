From: "bennyandresen" <bennyandresen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graalvm{8,11}-ce: init at 20.2.0
Date: Fri, 23 Oct 2020 07:22:39 +0000
Message-ID: <99631.c715055250@nixpkgs.nixlore.dev>
In-Reply-To: <99631@nixpkgs.nixlore.dev>
References: <99631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99631#issuecomment-715055250
X-GitHub-Login: bennyandresen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could we unite it with `graalvm{8,11}-ee` into one nix file?
> 
> It seems that it is basically the same code and differences only in `url` and `sha256`.
> 
> Then they will be better in sync in the future.
> `

I tried to do this at first but I reached my limits of Nix programming abilities. I wanted to parametrize them and then dispatch based on but I couldn't get the scoping and/or casing to work as I wanted them to.
I'm basically just stumbling from package to package just to get them to work and have them not look terrible.

I'm also in favor of this getting merged. I would love to update babashka and clj-kondo again for everyone using Nix and not continue using my private -bin packages.
