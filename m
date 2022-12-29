From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apcupsd: apcaccess does not respect config from services.apcupsd
Date: Thu, 29 Dec 2022 09:30:53 +0000
Message-ID: <208204.c1367187006@nixpkgs.nixlore.dev>
In-Reply-To: <208204@nixpkgs.nixlore.dev>
References: <208204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208204#issuecomment-1367187006
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinidoge: Do you know if we need to wrap all of `$out/bin/*` with `-f /path/to/apcupsd.conf`?

FYI:
* I don't have a working APC UPS anymore.
* I briefly looked into whether we can build apcupsd with `--sysconfdir=/etc`, but it wants to install stuff to sysconfdir at build time, which breaks the Nix model.
