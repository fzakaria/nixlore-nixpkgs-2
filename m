From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Mon, 18 Apr 2022 17:39:35 +0000
Message-ID: <161788.c1101596993@nixpkgs.nixlore.dev>
In-Reply-To: <161788@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#issuecomment-1101596993
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Issue seems to be that the symlink on the desktop points to the wrong place, trying to launch calamares without any of the nixos patches or modules. I'll push the fix when I get to my computer. Also for reference, launching from the command line won't work with `pkexec` by default. I prefer to use `sudo calamares`, but `pkexec env DISPLAY=$DISPLAY XAUTHORITY=$XAUTHORITY calamares` will also work.
