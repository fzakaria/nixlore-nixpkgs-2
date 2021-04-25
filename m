From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/adguardhome: init
Date: Sun, 25 Apr 2021 16:41:24 +0000
Message-ID: <120568.c826352922@nixpkgs.nixlore.dev>
In-Reply-To: <120568@nixpkgs.nixlore.dev>
References: <120568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120568#issuecomment-826352922
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it might make sense to introduce an `openFirewall` option to this module, although I am not exactly sure what it should cover. The port the webUI is served on is specified by `port`, but not the port the DNS server is served on (which is specified in the config file / on initial setup). However, ports 53 will be used in the vast majority of cases.
