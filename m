From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wake-On-Lan won't work, after poweroff
Date: Wed, 24 Jun 2020 13:59:53 +0000
Message-ID: <91352.c648838465@nixpkgs.nixlore.dev>
In-Reply-To: <91352@nixpkgs.nixlore.dev>
References: <91352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91352#issuecomment-648838465
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow, this module is old: I think it was contributed by @viric but I'm not sure, they have probably changed email address.

In any case, the option help says to check the `ethtool (1)` man page and it says these feature are not supported by all network cards/motherboard. I also think it has to be enabled from the BIOS, did you check?
