From: "generic-github-user" <generic-github-user@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using ZFS on desktop with stock kernel is bad experience
Date: Sat, 20 Jan 2024 20:55:14 +0000
Message-ID: <169457.c1902263116@nixpkgs.nixlore.dev>
In-Reply-To: <169457@nixpkgs.nixlore.dev>
References: <169457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169457#issuecomment-1902263116
X-GitHub-Login: generic-github-user
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some other things I have tried (unsuccessfully) -- I'm interested in hearing if any of these worked for others, and what other options I should consider:

- adding `boot.kernelParams = [ "elevator=none" ];`
- setting `sync=disabled` for all datasets and rebooting
- the `udev` modifications mentioned by Shawn8901
- setting `boot.kernelPackages = pkgs.linuxPackages_zen;`
- switching from KDE plasma to GNOME
- updating `spl_taskq_thread_bind` and `spl_taskq_thread_priority`

At this point I am beginning to doubt my problem is with ZFS itself (or the desktop environment for that matter), though I'm not sure where else I should be looking.
