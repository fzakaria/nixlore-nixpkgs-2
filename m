From: "dnaq" <dnaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mongodb 4.2 does not start correctly (with unifi-controller)
Date: Wed, 10 May 2023 16:10:46 +0000
Message-ID: <224201.c1542473658@nixpkgs.nixlore.dev>
In-Reply-To: <224201@nixpkgs.nixlore.dev>
References: <224201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224201#issuecomment-1542473658
X-GitHub-Login: dnaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm starting to think this is an issue with the unifi controller, my guess is that it somehow corrupts its database on write-heavy workloads (metrics enabled), and stops working. Saw something similar happen with a docker distribution of the unifi controller for aarch64.
