From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/syncthing: turn into RFC42 style settings
Date: Tue, 13 Jun 2023 13:23:14 +0000
Message-ID: <233386.c1589310273@nixpkgs.nixlore.dev>
In-Reply-To: <233386@nixpkgs.nixlore.dev>
References: <233386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233386#issuecomment-1589310273
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I didn't understand the point of configuring settings in terms of their aliases

Me too, but if others will insist, perhaps we can force the user to use (in this example) `watchDelay` and not `fsWatcherDelayS`, by triggering a warning or `throw`ing an error if the later is used.

I'll be able to live with the above suggestion, but I still think it's not too bad to ask our users to change some of these settings in order to conform to upstream's terminology - making us and the NixOS modules' users' maintenance burden easier
