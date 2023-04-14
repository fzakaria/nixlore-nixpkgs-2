From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flutter: add darwin support
Date: Fri, 14 Apr 2023 22:23:55 +0000
Message-ID: <210067.c1509354168@nixpkgs.nixlore.dev>
In-Reply-To: <210067@nixpkgs.nixlore.dev>
References: <210067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210067#issuecomment-1509354168
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The actual difference between the two platform-specific patches is minor:
> […]

In nixpkgs, we usually apply patches unconditionally for all architectures, so e.g. a version bump, and resulting breakage of the patch gets spotted easily. Is it possible to merge these two patches, so they work on both architectures?
