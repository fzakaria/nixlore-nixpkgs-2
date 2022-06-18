From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: packagekit service crashes in nixos-22.05
Date: Sat, 18 Jun 2022 16:17:56 +0000
Message-ID: <178163.c1159494909@nixpkgs.nixlore.dev>
In-Reply-To: <178163@nixpkgs.nixlore.dev>
References: <178163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178163#issuecomment-1159494909
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a theory that it was crashing due to some bad data migration. But even when starting with a fresh `/var/lib/PackageKit` I still see the crash.

I have another machine (laptop) that I think was originally on NixOS 21.05. That system does NOT have crashing packagekit after the NixOS 22.05 upgrade.

OTOH, I don't see any relevant system.stateVersion changes for packagekit between NixOS 21.05 and 22.05, so not sure why these two systems behave differently.
