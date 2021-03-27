From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netdata: add config option for disabling analytics
Date: Sat, 27 Mar 2021 16:06:22 +0000
Message-ID: <97361.c808754895@nixpkgs.nixlore.dev>
In-Reply-To: <97361@nixpkgs.nixlore.dev>
References: <97361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97361#issuecomment-808754895
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a note, Netdata is now switching from Google Analytics to a self-hosted solution. This seems to [apply to versions 1.29.4 and up](https://learn.netdata.cloud/docs/agent/anonymous-statistics#migration-from-google-analytics-and-google-tag-manager). The current version in nixpkgs master is 1.29.3, so it would still send to Google Analytics as far as I can tell, but I'll make note of it in the option description.
