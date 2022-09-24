From: "MilesBreslin" <MilesBreslin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `evscript` is not installed with setuid
Date: Sat, 24 Sep 2022 18:21:11 +0000
Message-ID: <192756.c1257036401@nixpkgs.nixlore.dev>
In-Reply-To: <192756@nixpkgs.nixlore.dev>
References: <192756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192756#issuecomment-1257036401
X-GitHub-Login: MilesBreslin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing because I cannot fix. This is a limitation of the nix store. To get the setuid bits on NixOS, use `security.wrappers` to install. I personally workaround this issue by running as a systemd service under the root user. See #99101 as an example of a similar issue.
