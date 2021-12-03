From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus-postfix-exporter: whitelist addr-family `AF_UNIX`
Date: Fri, 03 Dec 2021 17:11:20 +0000
Message-ID: <148471.c985687244@nixpkgs.nixlore.dev>
In-Reply-To: <148471@nixpkgs.nixlore.dev>
References: <148471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148471#issuecomment-985687244
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks a bit weird because permitting `AF_INET` and `AF_INET6` is done by the module above. Not sure if we should maybe duplicate it for clarity's sake? Other than that, LGTM :+1: 

All exporters are require ip sockets to be queried, so it's fine that this is implied.
