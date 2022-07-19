From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soundtouch: 2.2 -> 2.3.1 and update the repo URL
Date: Tue, 19 Jul 2022 14:00:34 +0000
Message-ID: <157171.c1189091632@nixpkgs.nixlore.dev>
In-Reply-To: <157171@nixpkgs.nixlore.dev>
References: <157171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157171#issuecomment-1189091632
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

all citrix* packages: I have not agreed EULA.
gscrabble: has already been failed to build since https://hydra.nixos.org/build/182879127 saying about packaging format (so unrelated to this PR)
ib-controller: is failed because I was unable to download oraclejdk8u281 (may be EULA?)
mapmap: is failed because gstreamer is failed to build since https://hydra.nixos.org/build/182284308
mmex: SHA256 hash of money-manager-ex mismatch
quodlibet*: has already been failed to build since https://hydra.nixos.org/build/183874640 saying about tests gtk values and paths stuff so unrelated.
subtitleeditor: same reason as mapmap, depends on gstreamer

looks good to me.
