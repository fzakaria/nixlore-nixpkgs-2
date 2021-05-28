From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-install: ask which admin account to set password for
Date: Fri, 28 May 2021 19:18:17 +0000
Message-ID: <124602.c850621154@nixpkgs.nixlore.dev>
In-Reply-To: <124602@nixpkgs.nixlore.dev>
References: <124602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124602#issuecomment-850621154
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've reverted this change. `nixos-install < /dev/null` can still be used for unattended installations.

It would still be nice to have explicit `--no-interaction` option then (so that it can be listed on help page).
