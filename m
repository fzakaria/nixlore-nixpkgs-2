From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] burpsuite: ease src override
Date: Sun, 27 Dec 2020 14:21:41 +0000
Message-ID: <107717.c751473338@nixpkgs.nixlore.dev>
In-Reply-To: <107717@nixpkgs.nixlore.dev>
References: <107717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107717#issuecomment-751473338
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 107717` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- burpsuite

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.
