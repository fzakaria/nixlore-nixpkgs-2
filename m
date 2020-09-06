From: "TethysSvensson" <TethysSvensson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox: Fix 404 error
Date: Sun, 06 Sep 2020 14:52:18 +0000
Message-ID: <97286.c687810673@nixpkgs.nixlore.dev>
In-Reply-To: <97286@nixpkgs.nixlore.dev>
References: <97286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97286#issuecomment-687810673
X-GitHub-Login: TethysSvensson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think having the version bump would be more appropriate:
> 
> ```
> busybox: 1.30.1-5 -> 1.30.1-6, fix 404
> ```
> 
> otherwise LGTM

It's not a version bump for the entire busybox package, just for the debian package we are using to get a single script for udhcpc.

The current version for busybox itself is 1.31.1.
