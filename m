From: "tengkuizdihar" <tengkuizdihar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: O3DE
Date: Tue, 04 Jan 2022 02:15:04 +0000
Message-ID: <150621.c1004478927@nixpkgs.nixlore.dev>
In-Reply-To: <150621@nixpkgs.nixlore.dev>
References: <150621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150621#issuecomment-1004478927
X-GitHub-Login: tengkuizdihar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, noob here,

Notable things that I found from the [welcome guide](https://o3de.org/docs/welcome-guide/setup/setup-from-github/building-linux) and [linux requirements](https://o3de.org/docs/welcome-guide/requirements/#linux).
1. Thankfully we have CMake package ready to be used.
2. Python seems to exist here, but do we need to pin it to a specific version? Seems like, they're using Python37, should we just use the latest (python3) and rely on backward compatibility?
3. This engine seems to have a writable directory so the engine could install packages. Could we also just use `$HOME/o3de-packages`, maybe at a dot in front so it's considered a hidden directory?
