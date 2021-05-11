From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_5_12: init at 5.12.2
Date: Tue, 11 May 2021 15:58:02 +0000
Message-ID: <122438.c838736166@nixpkgs.nixlore.dev>
In-Reply-To: <122438@nixpkgs.nixlore.dev>
References: <122438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122438#issuecomment-838736166
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There should be something like `linuxPackages_latest_zfs` and `linuxPackages_latest_zfsUnstable` that `linuxPackages_latest` should be redefined to if ZFS is used.

oh by refined do you mean automatically, so that the meaning of `linuxPackages_latest` changes depending on if zfs was used? that would feel like a little too much magic to me..
