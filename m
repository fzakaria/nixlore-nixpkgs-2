From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonvpn-cli: add missing dbus-python dependency
Date: Wed, 08 Jun 2022 14:13:35 +0000
Message-ID: <176905.c1149975317@nixpkgs.nixlore.dev>
In-Reply-To: <176905@nixpkgs.nixlore.dev>
References: <176905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176905#issuecomment-1149975317
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The dependency that needs it is `python3Packages.protonvpn-nm-lib`, and this has been already solved on #172939. Did you get another error specific to `protonvpn-cli`?
