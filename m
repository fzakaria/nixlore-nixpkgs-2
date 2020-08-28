From: "akamaus" <akamaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Creating LVM RAID fails due to missing device-mapper target
Date: Fri, 28 Aug 2020 06:38:29 +0000
Message-ID: <96433.c682356052@nixpkgs.nixlore.dev>
In-Reply-To: <96433@nixpkgs.nixlore.dev>
References: <96433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96433#issuecomment-682356052
X-GitHub-Login: akamaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`modprobe dm_raid` works, indeed, thanks! 
To others. Please note, there are other similar looking modules like `raid1`. Loading them doesn't fix the problem.
