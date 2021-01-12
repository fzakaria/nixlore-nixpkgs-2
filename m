From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babelfish: add meta.platforms
Date: Tue, 12 Jan 2021 21:57:09 +0000
Message-ID: <109178.c759061753@nixpkgs.nixlore.dev>
In-Reply-To: <109178@nixpkgs.nixlore.dev>
References: <109178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109178#issuecomment-759061753
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As commented in https://github.com/NixOS/nixpkgs/pull/108942#discussion_r556120123:

> Even though this may be the case, I feel like `platforms` should be set explicitly in all packages so that, when using plain `stdenv.mkDerivation` (or any wrapper that doesn't automagically set `platforms`), people don't forget to set it. The [manual states that "Platforms should be set"](https://nixos.org/manual/nixpkgs/stable/#reviewing-contributions-new-packages) (admittedly for the purpose of getting cached by Hydra).

> If somebody who is new to Nixpkgs bases their package on something that is `buildPythonPackage` or `buildGoModule` (but doesn't use a wrapper like those), they might not see `platforms` getting set and do the same, and (if uncaught) end up wondering why their package isn't being substituted.

Though it is true that my "substitution" reasoning (for this particular package) has been proven false.
