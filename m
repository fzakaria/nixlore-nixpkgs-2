From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages.mkDerivation: New `intermediates` output
Date: Thu, 20 Apr 2023 22:16:35 +0000
Message-ID: <213817.c1517011938@nixpkgs.nixlore.dev>
In-Reply-To: <213817@nixpkgs.nixlore.dev>
References: <213817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213817#issuecomment-1517011938
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cdepillabout I've added a test to show how to use the API. For now, how to manage the `previousIntermediates` is left as an exercise to the reader. But once https://github.com/NixOS/nix/pull/7362 is merged (we're working on getting a review from the Nix team) we'll be able to merge in the rest of https://github.com/NixOS/nixpkgs/pull/204020 (with a smaller diff).
