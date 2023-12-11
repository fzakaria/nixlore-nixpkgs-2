From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/container-config: fix useHostResolvConf default value
Date: Mon, 11 Dec 2023 22:04:36 +0000
Message-ID: <255761.r1776253673@nixpkgs.nixlore.dev>
In-Reply-To: <255761@nixpkgs.nixlore.dev>
References: <255761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255761#pullrequestreview-1776253673
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

According to [the options site](https://search.nixos.org/options?channel=23.11&from=0&size=50&sort=relevance&type=packages&query=networking.nameservers), leaving the list empty is also done when using DHCP. Did you test with that scenario also?

However, upon reading the issue from @delroth, I'm buying that this causes a better experience by default.

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
