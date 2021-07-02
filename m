From: "KenMacD" <KenMacD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using ZFS in combination with suspend to disk may cause filesystem corruption
Date: Fri, 02 Jul 2021 14:20:51 +0000
Message-ID: <106093.c873035864@nixpkgs.nixlore.dev>
In-Reply-To: <106093@nixpkgs.nixlore.dev>
References: <106093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106093#issuecomment-873035864
X-GitHub-Login: KenMacD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it make sense to automatically add `boot.kernelParams = [ "nohibernate" ];` in cases where zfs is in use?
