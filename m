From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Swap file created by the module not compatible with Linux 5.7
Date: Sat, 26 Sep 2020 00:22:44 +0000
Message-ID: <91986.c699238409@nixpkgs.nixlore.dev>
In-Reply-To: <91986@nixpkgs.nixlore.dev>
References: <91986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91986#issuecomment-699238409
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `linuxPackages_latest` → `linuxPackages_5_7` bump [also happened in 20.03](https://github.com/NixOS/nixpkgs/commit/86a9689852f6e867d364e62f98b2ce0c50621c39) so people using swap created by the module and running `linuxPackages_latest` already encountered the bug. People using regular `linuxPackages` will not be affected in 20.09 since it still points to `linuxPackages_5_4`. Moving this to 21.03 Blockers.
