From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [22.11] julia: backport various fixes and updates
Date: Tue, 03 Jan 2023 08:21:52 +0000
Message-ID: <208702.c1369492920@nixpkgs.nixlore.dev>
In-Reply-To: <208702@nixpkgs.nixlore.dev>
References: <208702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208702#issuecomment-1369492920
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sun 01 Jan 2023, ofborg[bot] wrote:
> 
> @ofborg[bot] requested your review on: NixOS/nixpkgs#208702 [22.11] julia: backport various fixes and updates.

s/JULIA_CPU_TERGET/JULIA_CPU_TARGET/ for the aarch64 source build?

In agreement that we should backport to 22.11 as 1.8.3 is now end of life and will not receive security patches.
