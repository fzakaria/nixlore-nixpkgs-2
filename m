From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: offer Linux kernel DRM circumvention option to enable ZFS on 6.2+
Date: Thu, 04 May 2023 17:26:25 +0000
Message-ID: <227165.c1535146382@nixpkgs.nixlore.dev>
In-Reply-To: <227165@nixpkgs.nixlore.dev>
References: <227165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227165#issuecomment-1535146382
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a new approach which is more honest about what we are offering. :)
NixOS won't distribute ZFS kernels for 6.2+ this way, so I don't think there's any risk for the project anymore.

Anyone who wants to cache it and circumvent Linux access control/DRM protection for putting a CPU in the right mode for doing SIMD can now enjoy doing it in one flag.
