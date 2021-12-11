From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jitsi-meet: Mitigate CVE-2021-44228
Date: Sat, 11 Dec 2021 18:43:52 +0000
Message-ID: <150021.c991744743@nixpkgs.nixlore.dev>
In-Reply-To: <150021@nixpkgs.nixlore.dev>
References: <150021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150021#issuecomment-991744743
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Shouldn't this also be backported to 21.05?

According to [upstream](https://community.jitsi.org/t/cve-2021-44228-and-jitsi-components/108844):
> Jitsi-videobridge instances older than 2.1-504 (May 2021) with callstats enabled should be updated to 2.1-504 or newer.

Which doesn't affect any of NixOS' supported channels. Accordingly this mitigation doesn't seem necessary after all.

([Additional info](https://github.com/jitsi/jitsi-videobridge/issues/1773#issuecomment-991312292))
