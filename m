From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/earlyoom: bring the module up to date
Date: Mon, 21 Mar 2022 13:46:00 +0000
Message-ID: <163663.c1073916777@nixpkgs.nixlore.dev>
In-Reply-To: <163663@nixpkgs.nixlore.dev>
References: <163663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163663#issuecomment-1073916777
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Relaxed the type of `free{Mem,Swap}Threshold` to fix https://github.com/NixOS/nixpkgs/issues/83504, and added `reportInterval` to avoid log flooding (the interval defaults to one second when not using upstream's config file... https://github.com/rfjakob/earlyoom/issues/177#issuecomment-602203189).

Tested locally, works fine.
@ofborg test earlyoom
