From: "RicArch97" <RicArch97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrgb: 0.7 -> 0.8
Date: Thu, 15 Dec 2022 13:40:00 +0000
Message-ID: <204820.c1353083920@nixpkgs.nixlore.dev>
In-Reply-To: <204820@nixpkgs.nixlore.dev>
References: <204820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204820#issuecomment-1353083920
X-GitHub-Login: RicArch97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got this information from an OpenRGB developer when i was trying to package this update myself;
The `60-openrgb.rules` should be automatically built, by a script. This script should however also contain a commit ID, which can be used for trouble shooting purposes. Can you confirm that the commit ID exists in this file?

> the script is called with the commit ID and source path.
>
>Taken from OpenRGB.pro
>udev_rules.extra    = $$PWD/scripts/build-udev-rules.sh $$PWD $$GIT_COMMIT_ID
>
> The source path is no big deal if you're building in place . The Commit ID stamps the outfile rules with the commit ID
> to know which build it belongs to for troubleshooting purposes

Might not be a big deal but mentioning it just in case. Haven't had time to tested the PR yet.
