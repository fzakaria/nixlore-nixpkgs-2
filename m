From: "flexiondotorg" <flexiondotorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.05] linuxPackages.mwprocapture: 1.3.0.4328 -> 1.3.0.4373
Date: Sat, 12 Aug 2023 20:47:44 +0000
Message-ID: <248763.r1575413630@nixpkgs.nixlore.dev>
In-Reply-To: <248763@nixpkgs.nixlore.dev>
References: <248763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248763#pullrequestreview-1575413630
X-GitHub-Login: flexiondotorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

No functionality changes, just a fix to build against Linux 6.4, and still builds against earlier supported kernels. Required if you want a current kernel since 6.3 was removed from 23.05.

Reviewed-by: flexiondotorg <flexiondotorg@users.noreply.github.com>
