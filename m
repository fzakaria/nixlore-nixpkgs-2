From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] netbox: 3.3.9 -> 3.4.7, netbox_3_3: init at 3.3.10, RFC42-style options, more tests
Date: Sun, 12 Mar 2023 17:06:23 +0000
Message-ID: <206983.c1465249600@nixpkgs.nixlore.dev>
In-Reply-To: <206983@nixpkgs.nixlore.dev>
References: <206983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206983#issuecomment-1465249600
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have tried having a more conservative approach once, by leaving older versions, but it meant having unmaintained versions with potential security vulnerabilities available in nixpkgs confused

We can use `knownVulnerabilities` and let people know it's time to upgrade or they can choose to permit vulnerable versions. We can also backport when possible.

> It's kinda hard to have automatic migration testing, with the way things are built... I know quite a lot of services in NixOS that does automatic migration, without much issue, so my policy has always been "do automatic migration, gatekeep behing `stateVersion` on major upgrades, or when release notes mention something important"

Yes, I don't think automatic migration testing is feasible neither.

My question is regarding this specific package, do you think we should keep older version around for at least one release cycle and give the opportunity to users to upgrade gracefully?
