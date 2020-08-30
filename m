From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytorch-bin: init at 1.6.0
Date: Sun, 30 Aug 2020 16:44:04 +0000
Message-ID: <96669.c683442648@nixpkgs.nixlore.dev>
In-Reply-To: <96669@nixpkgs.nixlore.dev>
References: <96669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96669#issuecomment-683442648
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm assuming that we should add a comment about keeping the two version in sync for dependency reasons. Something like:
> 
> ```
>   # dont forget to update pytorch{,-bin} to the same version
>   version = "1.6.0";
> ```
> 
> would help when reviewing r-ryantm PRs

Added.
