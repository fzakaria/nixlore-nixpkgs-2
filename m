From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add nixpkgs tooling for `pnpm-lock.yaml`
Date: Wed, 19 Jul 2023 10:12:47 +0000
Message-ID: <231513.c1641812173@nixpkgs.nixlore.dev>
In-Reply-To: <231513@nixpkgs.nixlore.dev>
References: <231513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231513#issuecomment-1641812173
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having a `fetchPnpmDeps` function would be a necessary first step towards adding `mkPnpmPackage`, and would indeed be useful for more complicated purposes. For packages that don't need the complexity, having a `mkPnpmPackage` function makes the easy thing easy.

I think it's good to have `mk*Package` to keep the API similar to other package managers currently supported by nixpkgs (`yarn` and `npm` both have a `mk<Name>Package` function).
