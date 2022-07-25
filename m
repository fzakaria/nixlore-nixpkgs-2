From: "psydvl" <psydvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bottles: Add an override for the wine package used
Date: Mon, 25 Jul 2022 17:45:24 +0000
Message-ID: <182540.c1194405860@nixpkgs.nixlore.dev>
In-Reply-To: <182540@nixpkgs.nixlore.dev>
References: <182540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182540#issuecomment-1194405860
X-GitHub-Login: psydvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Watch this link to see when PR will merged into your channel
https://nixpk.gs/pr-tracker.html?pr=182850
After that you can replace `bottles` with
``` nix
bottles.override { wine = wineWowPackages.staging }
```
