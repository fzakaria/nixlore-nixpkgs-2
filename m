From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.05] linux: remove 5.18
Date: Tue, 15 Nov 2022 10:40:53 +0000
Message-ID: <191774.c1315122822@nixpkgs.nixlore.dev>
In-Reply-To: <191774@nixpkgs.nixlore.dev>
References: <191774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191774#issuecomment-1315122822
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 I had to use a kernel >= 5.18 because the graphics card on my Dell XPS 13 (2022) is not supported by older kernels. Linux 6.0 has the problem that zfs is marked as broken on it (though with `allowBroken`, it seems to work...).

Regarding the CVE: preventing the user from upgrading means they continue to be vulnerable to not just the CVEs in the kernel, but also in every other package. (E.g. it causes users to be stuck with an outdated Firefox.)
