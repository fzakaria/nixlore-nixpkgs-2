From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions.stable: Remove 2.4 to 2.7
Date: Fri, 22 Apr 2022 15:05:01 +0000
Message-ID: <169626.c1106605290@nixpkgs.nixlore.dev>
In-Reply-To: <169626@nixpkgs.nixlore.dev>
References: <169626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169626#issuecomment-1106605290
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It also seems potentially useful to me to keep these around for 22.05, since _a lot_ of users will be coming from nix 2.3.x and will run into a bunch of issues when upgrading to nix >2.4.
Having these intermediary versions will allow them to figure out if the things that broke when going from 2.3 to 2.8 worked at some point inbetween.
