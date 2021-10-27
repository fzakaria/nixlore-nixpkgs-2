From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] coreutils: Disable SEEK_HOLE due to corruption
Date: Wed, 27 Oct 2021 16:48:43 +0000
Message-ID: <143097.c953114164@nixpkgs.nixlore.dev>
In-Reply-To: <143097@nixpkgs.nixlore.dev>
References: <143097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143097#issuecomment-953114164
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @happysalada are you using zfs on darwin by any chance? We know zfs has issues with SEEK_HOLE at least. If not zfs what file system is the copy being done _from_. Thanks

To my knowledge we could also reproduce (consistently even) with tmpfs and ext4. Edit: On Linux
