From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlbuild: isStatic -> isMusl for the "pie" hardening check
Date: Fri, 24 Sep 2021 23:05:48 +0000
Message-ID: <139345.c926962308@nixpkgs.nixlore.dev>
In-Reply-To: <139345@nixpkgs.nixlore.dev>
References: <139345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139345#issuecomment-926962308
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I think the hardeningDisable here can be removed entirely after https://github.com/NixOS/nixpkgs/pull/135619 (currently in staging), care to give it a try?

I'm okay with merging this as an interim fix, as long as we don't forget to reenable PIE hardening after https://github.com/NixOS/nixpkgs/pull/135619 lands.
