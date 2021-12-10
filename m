From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jitsi-meet: Mitigate CVE-2021-44228
Date: Fri, 10 Dec 2021 10:10:22 +0000
Message-ID: <150021.r828715524@nixpkgs.nixlore.dev>
In-Reply-To: <150021@nixpkgs.nixlore.dev>
References: <150021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150021#pullrequestreview-828715524
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think commits other than "nixos/jitsi-videobridge: Mitigate CVE-2021-44228" can be removed, as those programs don't use Log4J, and as such are unaffected by the vulnerability.
