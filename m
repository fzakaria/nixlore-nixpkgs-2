From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] supercollider: add plugin support; supercolliderPlugins.sc3-plugins: init at 3.11.1
Date: Fri, 21 Jan 2022 12:19:46 +0000
Message-ID: <147011.c1018457866@nixpkgs.nixlore.dev>
In-Reply-To: <147011@nixpkgs.nixlore.dev>
References: <147011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147011#issuecomment-1018457866
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've rebased on latest `master` again since #154497 was merged

Edit: It looks like the ofborg build failed on aarch64-linux because the latest `nixpkgs:trunk:python39Packages.pyqt5.aarch64-linux` build failed in Hydra (https://hydra.nixos.org/build/164494651), and since it wasn't cached, ofborg hit a timeout while trying to build that dependency itself. I'll rebase again when that job succeeds on Hydra and gets cached, so that the ofborg build can succeed on aarch64-linux
