From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/snapraid: init
Date: Mon, 21 Jun 2021 13:53:25 +0000
Message-ID: <127245.c865051403@nixpkgs.nixlore.dev>
In-Reply-To: <127245@nixpkgs.nixlore.dev>
References: <127245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127245#issuecomment-865051403
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by adding the directories containing the contents files to `ReadWritePaths`.

I did notice that with your VM spec that `snapraid touch` didn't seem to set the sub-second timestamps, but when using XFS instead of ext4 I didn't get the same issue. Not sure what's going on but I don't think it is connected to SnapRAID.
