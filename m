From: "TredwellGit" <TredwellGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_5_12: init at 5.12.2
Date: Mon, 10 May 2021 18:37:48 +0000
Message-ID: <122438.c837116930@nixpkgs.nixlore.dev>
In-Reply-To: <122438@nixpkgs.nixlore.dev>
References: <122438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122438#issuecomment-837116930
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There should be something like `linuxPackages_latest_zfs` and `linuxPackages_latest_zfsUnstable` that `linuxPackages_latest` should be redefined to if ZFS is used.
