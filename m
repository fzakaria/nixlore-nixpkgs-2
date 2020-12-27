From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calamares: 3.2.17.1 -> 3.2.35.1
Date: Sun, 27 Dec 2020 23:34:19 +0000
Message-ID: <107749.c751529035@nixpkgs.nixlore.dev>
In-Reply-To: <107749@nixpkgs.nixlore.dev>
References: <107749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107749#issuecomment-751529035
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 107749` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- calamares

cmake is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

`patchPhase` should not be overridden, use `postPatch` instead.
