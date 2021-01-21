From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libexosip: 4.1.0 -> 5.2.0
Date: Thu, 21 Jan 2021 13:05:37 +0000
Message-ID: <110231.c764629700@nixpkgs.nixlore.dev>
In-Reply-To: <110231@nixpkgs.nixlore.dev>
References: <110231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110231#issuecomment-764629700
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Either update sipwitch, too or try to find a patch.

Sorry I missed that, I do not have `NIXPKGS_ALLOW_INSECURE=1` set so it seems that my local run of nixpkgs-review did not show me the issue.

I'm not sure what to do here. The breaking change in the API of libexosip (`eXosip_call_build_prack`) does not seem trivial to fix, the upstream project seems dead (no commits since 2015 and barely any activity on the mailing list since 2016) and the maintainer of the package has step out in 2018 (66d7126255b96a3d9c1cc0cdd7c2cd79d1789758). Since liblinphone/linphone  which are depending upon libexosip are still well alive maybe it is worth to drop the sipswitch package so we can move forward.
What do you think?
