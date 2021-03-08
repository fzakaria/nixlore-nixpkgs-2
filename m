From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Mon, 08 Mar 2021 11:07:29 +0000
Message-ID: <112477.c792679748@nixpkgs.nixlore.dev>
In-Reply-To: <112477@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#issuecomment-792679748
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 I am now passing the deps to buildMix, let me know if that is you had in mind. I updated the docs as well to reflect the change.

I updated the build.nix in the nix_demo repo to take into account the new architecture.

@mkg20001 I added a build_reticulum.nix to the nix_demo repo in case you want to test with the new setup.

Always interested if you think there are ways to make this better.
