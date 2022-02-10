From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `swapDevices` doesn't create a proper swapfile on btrfs
Date: Thu, 10 Feb 2022 01:50:25 +0000
Message-ID: <156829.c1034403427@nixpkgs.nixlore.dev>
In-Reply-To: <156829@nixpkgs.nixlore.dev>
References: <156829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156829#issuecomment-1034403427
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the update. I originally used `dd` , but switched after reading that `fallocate` should be much faster (and have to admit I can't remember if I tested that change yet -- thank you for the feedback). I've switched it back to `dd`.
