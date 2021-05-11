From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_5_12: init at 5.12.2
Date: Tue, 11 May 2021 15:36:15 +0000
Message-ID: <122438.c838695537@nixpkgs.nixlore.dev>
In-Reply-To: <122438@nixpkgs.nixlore.dev>
References: <122438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122438#issuecomment-838695537
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am trying to suggest something that easily works now to keep ZFS working with `linuxPackages_latest`.
> 
> Do you mean `linuxPackages_testing` instead of `linux_unstable`?

I meant `linuxPackages_latest` actually, sorry about that. I guess introducing `linuxPackages_latest_zfs` doesn't do any harm. At least if people are willing to keep an eye on it, so it doesn't lag behind.  It would be really good to have an opinion by @NeQuissimus on that.
