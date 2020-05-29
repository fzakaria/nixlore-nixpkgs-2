From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Metrics job failure blocks nixpkgs-unstable
Date: Fri, 29 May 2020 12:20:19 +0000
Message-ID: <89152.c635942248@nixpkgs.nixlore.dev>
In-Reply-To: <89152@nixpkgs.nixlore.dev>
References: <89152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89152#issuecomment-635942248
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> in the past few days I suspected that the job is starting to hit RAM limit

I watched it recently to run close (a couple hundred MBs) and the current failures usually take many minutes instead of the usual few, so I'm fairly certain it's getting low on RAM.  I plan to cannibalize from another system to increase it by another 2G in 24h.
