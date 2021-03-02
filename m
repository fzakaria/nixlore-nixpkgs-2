From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Tue, 02 Mar 2021 03:26:16 +0000
Message-ID: <112477.c788551028@nixpkgs.nixlore.dev>
In-Reply-To: <112477@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#issuecomment-788551028
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@minijackson @DianaOlympos I have updated the docs to build the frontend dependencies in a separate derivation.
The example I put is using node2nix, I would be happy to include any other way you use to build frontend dependencies.

The way I understand it, the last thing left to solve is the git dependency problem.
@mkg20001 Do you have an example of a dependency i can test this with?
I will be happy to add it to the nix_demo repo so everybody can see.
