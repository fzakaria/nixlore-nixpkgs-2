From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ns-usbloader: init at 7.0
Date: Sat, 29 Jul 2023 14:28:29 +0000
Message-ID: <245931.c1656742689@nixpkgs.nixlore.dev>
In-Reply-To: <245931@nixpkgs.nixlore.dev>
References: <245931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245931#issuecomment-1656742689
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah. Outside of limiting the package to x86_64-linux and aarch64-linux with a if statement to swap the mvnHash based on architecture, then adding a comment expressing it's TODO/FIXME status.

I have no ability to test it on other architectures than that. But seems like a good first PR.
