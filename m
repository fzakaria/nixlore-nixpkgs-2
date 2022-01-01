From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openimagedenoise: 1.4.1 -> 1.4.2
Date: Sat, 01 Jan 2022 11:34:17 +0000
Message-ID: <149441.c1003545652@nixpkgs.nixlore.dev>
In-Reply-To: <149441@nixpkgs.nixlore.dev>
References: <149441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149441#issuecomment-1003545652
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change and build result looks good to me


    Added support for 16-bit half-precision floating-point images
    Added oidnGetBufferData and oidnGetBufferSize functions
    Fixed performance issue on x86 hybrid architecture CPUs (e.g. Alder Lake)
    Fixed build error when using OpenImageIO 2.3 or later
    Upgraded to oneTBB 2021.4.0 in the official binaries
