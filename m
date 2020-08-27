From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Creating LVM RAID fails due to missing device-mapper target
Date: Thu, 27 Aug 2020 11:16:03 +0000
Message-ID: <96433.c681884860@nixpkgs.nixlore.dev>
In-Reply-To: <96433@nixpkgs.nixlore.dev>
References: <96433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96433#issuecomment-681884860
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try `modprobe dm_mirror` (or `dm_raid` for other RAID modes) that should work IIRC.
