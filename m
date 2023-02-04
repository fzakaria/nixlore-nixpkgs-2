From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGo{Module,Package}: respect nix hardening flags when setting buildmode
Date: Sat, 04 Feb 2023 13:25:03 +0000
Message-ID: <213480.c1416750202@nixpkgs.nixlore.dev>
In-Reply-To: <213480@nixpkgs.nixlore.dev>
References: <213480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213480#issuecomment-1416750202
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the best way to test this? I thought I could set `NIX_HARDENING_ENABLE` and run `nix-build -A somegoapp` but it doesn't seem to work that way.
