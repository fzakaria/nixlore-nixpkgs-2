From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cakelisp: init at 0.1.0
Date: Wed, 23 Dec 2020 07:12:09 +0000
Message-ID: <107439.c749979634@nixpkgs.nixlore.dev>
In-Reply-To: <107439@nixpkgs.nixlore.dev>
References: <107439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107439#issuecomment-749979634
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 107439` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- cakelisp

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.
