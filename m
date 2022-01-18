From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expat: 2.4.2 -> 2.4.3 (security)
Date: Tue, 18 Jan 2022 07:23:43 +0000
Message-ID: <155253.c1015135557@nixpkgs.nixlore.dev>
In-Reply-To: <155253@nixpkgs.nixlore.dev>
References: <155253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155253#issuecomment-1015135557
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`staging-next` seems the only other realistic option, and the sooner the less rebuilds we'd waste.  It would get into `nixos-unstable` a couple weeks sooner but push back other changes about one week later (or more if we decide later).

`staging` is the cheaper option, and the timing doesn't really matter, as long as the merge happens before the next iteration starts.
