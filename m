From: "0x715C" <0x715C@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: CEMU
Date: Mon, 12 Sep 2022 14:15:27 +0000
Message-ID: <188187.c1243807970@nixpkgs.nixlore.dev>
In-Reply-To: <188187@nixpkgs.nixlore.dev>
References: <188187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188187#issuecomment-1243807970
X-GitHub-Login: 0x715C
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just found this PR to make cemu use XDG directories: [cemu-project/Cemu#130](https://github.com/cemu-project/Cemu/pull/130) If that gets merged, we wouldn't need to do anything special.

Seems to [work](https://github.com/0x715C/CemuFlake/blob/xdgDirs/flake.nix).
You need to edit $XDG_CONFIG_HOME/cemu/settings.xml,
In `<Graphic>` change `<api>1</api>` to `<api>0</api>`

Sound appears non-functional?
