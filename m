From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS snapshot dir not accessible in non-root `neededForBoot` mounts
Date: Thu, 03 Oct 2024 07:33:25 +0000
Message-ID: <257505.c2390721708@nixpkgs.nixlore.dev>
In-Reply-To: <257505@nixpkgs.nixlore.dev>
References: <257505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257505#issuecomment-2390721708
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When I tested it I believe I was able to reproduce it with systemd stage1 and with the legacy stage1.
> 
> @Shawn8901 Did you check if the contents of the `/persist/.zfs/snapshot/zrepl_20240409_202739_000` is correct?

Okay now I got it. Can repro. Hadn't read the inital content careful enough.
