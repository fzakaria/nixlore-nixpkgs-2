From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: add armv7 to supported platforms
Date: Tue, 22 Aug 2023 12:51:11 +0000
Message-ID: <250662.c1688125399@nixpkgs.nixlore.dev>
In-Reply-To: <250662@nixpkgs.nixlore.dev>
References: <250662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250662#issuecomment-1688125399
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It happens a lot of time that a platform gets supported later by ZFS "officially", the problem is usually that you cannot know the "test story" for a non-unexpected support: kernel versions, architectures.

This bring the issue in nixpkgs of: "what do we want to communicate to users? only officially supported stuff?" etc.

I'd suggest to open a PR in ZFS upstream to backport the support to 2.1.13 staging.
