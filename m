From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/inadyn: init
Date: Mon, 01 Apr 2024 00:30:53 +0000
Message-ID: <260962.c2028969181@nixpkgs.nixlore.dev>
In-Reply-To: <260962@nixpkgs.nixlore.dev>
References: <260962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260962#issuecomment-2028969181
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Summary of latest changes:
 - Rebased on master
 - Service no longer runs as `DynamicUser`, this seemed to be the simplest way of letting include directives work
 - Include directives work
 - Log level is configurable
 - `AF_NETLINK` capability added
 - Use of systemd timer format documented

@SuperSandro2000 what else do you think would be useful to add other than the existing warning to point users in the direction of secure credentials management?
