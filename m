From: "Galagora" <Galagora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidStudioPackages.{dev,canary}: 4.2.0.7 -> 4.2.0.8
Date: Sun, 30 Aug 2020 04:16:56 +0000
Message-ID: <96573.c683374096@nixpkgs.nixlore.dev>
In-Reply-To: <96573@nixpkgs.nixlore.dev>
References: <96573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96573#issuecomment-683374096
X-GitHub-Login: Galagora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @meutraa, could you take over the beta branch? Downloading new versions takes very long (slow net + distant servers) and using them is annoying (because of the sway issues). Also, I now use Canary anyways (because of Jetpack compose). Remove me in the update to RC 1.

Also, if you're interested, you could probably automate the whole update process by configuring a VM (see [nixos/tests](https://github.com/NixOS/nixpkgs/tree/master/nixos/tests)) then using accessibility APIs (much easier and more reliable than raw input events) to control Studio (check out [LDTP](https://github.com/ldtp/ldtp2)).

And if the reviews are taking long, check out the NixOS Discord's pr-review-request channel.
