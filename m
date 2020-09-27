From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cloud-init: 0.7.9 -> 20.2 (python3!)
Date: Sun, 27 Sep 2020 14:16:52 +0000
Message-ID: <95746.c699641156@nixpkgs.nixlore.dev>
In-Reply-To: <95746@nixpkgs.nixlore.dev>
References: <95746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95746#issuecomment-699641156
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 I just stubled over some old work from me in January on this (which I never pushed, boo).

I just rebased and pushed it to https://github.com/flokli/nixpkgs/commits/cloud-init.

At least https://github.com/flokli/nixpkgs/commit/b19bcea4089f6292be44c6266eca18d95fb6d533 seems to be a good addition for more test coverage, and maybe the `hostnamectl` patch as well, if applicable to the more recent `20.2` version (given NixOS now support setting transient ones).
