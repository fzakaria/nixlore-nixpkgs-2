From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: _1password-gui is out of date on 20.09 (no longer functions as a result)
Date: Sat, 12 Dec 2020 08:32:35 +0000
Message-ID: <106684.c743724005@nixpkgs.nixlore.dev>
In-Reply-To: <106684@nixpkgs.nixlore.dev>
References: <106684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106684#issuecomment-743724005
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reporting this! I run unstable, so I didn't notice this. I have made a PR to backport the latest release #106722. Unfortunately, it also requires that we add Electron 11 to 20.09. Let's see if the release maintainers think this is acceptable.
