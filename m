From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: offer Linux kernel DRM circumvention option to enable ZFS on 6.2+
Date: Sat, 22 Apr 2023 18:27:53 +0000
Message-ID: <227165.c1518722752@nixpkgs.nixlore.dev>
In-Reply-To: <227165@nixpkgs.nixlore.dev>
References: <227165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227165#issuecomment-1518722752
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but it's definitely not a great idea, IMO.

There is zero impact on other users. This has nothing to do with re-licensing. The whole of the linux kernel is under the GPL before and after applying this patch. We don't need any permission to apply patches to Linux kernel. The license allows us to change code as long as we publish the changes, which is done by publishing the patch. If we would introduce a new kernel symbol that would expose the old function under a different name this would be also perfectly compliant with the GPL.
