From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xwayland 22.1.8 -> 23.1.1
Date: Tue, 04 Apr 2023 06:07:57 +0000
Message-ID: <223864.c1495402240@nixpkgs.nixlore.dev>
In-Reply-To: <223864@nixpkgs.nixlore.dev>
References: <223864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223864#issuecomment-1495402240
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failures above:
 - ngw-panel* build for me
 - python311Packages.qtile-extras* failed on master already (they build with the default python 3.10)
 - xmonad_log_applet was already marked as broken
 
I also built xwayland on aarch64-linux.
