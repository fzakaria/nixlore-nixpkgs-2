From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin.adv_cmds: darwin.adv_cmds
Date: Sun, 15 May 2022 15:04:51 +0000
Message-ID: <103172.c1126959963@nixpkgs.nixlore.dev>
In-Reply-To: <103172@nixpkgs.nixlore.dev>
References: <103172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103172#issuecomment-1126959963
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As discussed in https://github.com/Homebrew/legacy-homebrew/issues/14847, this should only affect systems for which the `launchctl limit maxfiles` setting is changed. With a regression https://github.com/NixOS/nix/issues/4046 in the never versions of Nix, more users should need to change that setting.
