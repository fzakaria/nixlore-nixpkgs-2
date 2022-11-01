From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: sync nginx configuration with upstream's recommendation
Date: Tue, 01 Nov 2022 15:05:37 +0000
Message-ID: <198130.c1298650948@nixpkgs.nixlore.dev>
In-Reply-To: <198130@nixpkgs.nixlore.dev>
References: <198130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198130#issuecomment-1298650948
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed `recommendedProxySettings`s option as it is no longer required. Also, this option could globally affect other sites.
