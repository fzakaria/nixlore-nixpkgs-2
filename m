From: "InLaw" <InLaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python3x vs Python3xFull # pkgs broken and overlay without effect
Date: Sat, 09 Jan 2021 07:21:11 +0000
Message-ID: <108773.c757109833@nixpkgs.nixlore.dev>
In-Reply-To: <108773@nixpkgs.nixlore.dev>
References: <108773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108773#issuecomment-757109833
X-GitHub-Login: InLaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> that's because your override is incorrect. You need to pass `self = python38Full;`. Check the Nixpkgs manual Python section. Closing this.

Your are not referencing to "`Nixpkgs manual Python section`" (would be nice to get a specific link) instead you are talking about 
`nixpkgs-channels/pkgs/top-level/all-packages.nix:10153:`
```
python38Full = python38.override {
self = python38Full;
```
- I cannot yet see how that is solving the overlay issue


Why this confusion?
