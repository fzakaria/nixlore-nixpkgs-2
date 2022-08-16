From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.django-compressor: Enable more tests
Date: Tue, 16 Aug 2022 13:52:52 +0000
Message-ID: <186298.c1216669683@nixpkgs.nixlore.dev>
In-Reply-To: <186298@nixpkgs.nixlore.dev>
References: <186298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186298#issuecomment-1216669683
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> that `calmjs.parse` might also not have been imported correctly through the packages set up by Nix.

I think the source just shadows the import while testing.



> Please make sure the minimum set of test passed before this is merged.

Don't worry, I think we'll manage this :)

---

@onny Can you please try to debug more on your own or seek help in the python matrix channel before opening upstream issues? Many problems are related to how nixpkgs does things or the absend of pinning we do and we don't want to take upstreams time with that.
