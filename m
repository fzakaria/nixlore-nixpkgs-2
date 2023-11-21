From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jupyter: Broken, Schema not found
Date: Tue, 21 Nov 2023 08:50:56 +0000
Message-ID: <255923.c1820481889@nixpkgs.nixlore.dev>
In-Reply-To: <255923@nixpkgs.nixlore.dev>
References: <255923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255923#issuecomment-1820481889
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@defjaf
Thanks for the information.
I still don't know what is causing this problem, but it seems that some update has changed the search paths for jupyter_path and others.
Besides notebook >= 7, I also encountered the same error with nbclassic >= 1. I suspect it's a problem in the mentioned paths.py or some other core part of jupyter_core.
I fixed the problem with the nixpkgs package, but I will take another look at it when I have some time after the 23.11 release.
