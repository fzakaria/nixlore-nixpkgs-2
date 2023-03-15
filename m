From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/caddy: change `acmeCA` default to `null`, omit empty `bind` directive
Date: Wed, 15 Mar 2023 09:34:11 +0000
Message-ID: <219791.c1469662263@nixpkgs.nixlore.dev>
In-Reply-To: <219791@nixpkgs.nixlore.dev>
References: <219791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219791#issuecomment-1469662263
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm thinking there could be consequences for people already using caddy via the module changing their CA
Is it worth having a nixos state check and existing deployments use the old value?
