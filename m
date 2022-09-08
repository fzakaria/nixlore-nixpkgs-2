From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jd-cli: init at 1.2.1
Date: Thu, 08 Sep 2022 06:15:50 +0000
Message-ID: <187927.c1240270739@nixpkgs.nixlore.dev>
In-Reply-To: <187927@nixpkgs.nixlore.dev>
References: <187927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187927#issuecomment-1240270739
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Why do you have most of the definitions outside of `stdenv.mkDerivation`?
> 
> It's a pattern I've seen elsewhere in `nixpkgs` for using a fixed-output derivation for the dependencies from Maven. The `src`, `pname` and `version` are required for both `deps` and the main derivation.
> 
> Would it be better to move `deps` into the main derivation? I suppose that would make overlays easier to write.

If this is a Meven specific pattern then I guess it's fine :)
