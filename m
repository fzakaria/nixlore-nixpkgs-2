From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake/setup-hook.sh: Don't skip build-RPATH
Date: Wed, 18 Aug 2021 06:32:06 +0000
Message-ID: <108496.c900856588@nixpkgs.nixlore.dev>
In-Reply-To: <108496@nixpkgs.nixlore.dev>
References: <108496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108496#issuecomment-900856588
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Thx for the thorough analysis @smancill.

> But first, I don't think this PR is properly created. It just merged staging back instead of rebasing

This comes from me fixing a merge conflict via the webinterface while on a train on my phone. 😄

> and it shouldn't modify all derivations setting -DCMAKE_SKIP_BUILD_RPATH=OFF, at least not in the same commit. It just makes hard to track the main change with all the noise of the modified derivations.

That's a valid point. I'll split that from the setup-hook change. (I do however think that a treewide change to clean up all of these would be fine)
