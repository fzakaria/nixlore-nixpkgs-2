From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mistune_0_8: mark `knownVulnerabilities` for CVE-2022-34749
Date: Sat, 13 Aug 2022 13:46:56 +0000
Message-ID: <184209.c1214162674@nixpkgs.nixlore.dev>
In-Reply-To: <184209@nixpkgs.nixlore.dev>
References: <184209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184209#issuecomment-1214162674
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked at the fix they applied and the affected code does not even exists in 0.8. The knownVulnerabilities is not correct.
Also the CVE itself says that the issue only ever existed in 2.0.2 onwards.
