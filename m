From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bcachefs-tools: unstable-2023-01-31 -> unstable-2023-05-13
Date: Sat, 13 May 2023 06:42:33 +0000
Message-ID: <231609.c1546545640@nixpkgs.nixlore.dev>
In-Reply-To: <231609@nixpkgs.nixlore.dev>
References: <231609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231609#issuecomment-1546545640
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My memory is fuzzy on details since it was back in November.  I probably need to have a look at the mount wrapper, and the changes that have been made recently, because originally it didn't support mounting by disks, only UUID's and it needed to be copied in to the inird, but now it's all linked statically, so probably not actually needed anymore.

There was also an issue with crc32_intel not being loaded causing performance issues, and I'm probably just rambling.

https://github.com/YellowOnion/nixpkgs/commit/3bee5fd71aef02028a306e6efdbe6fb2bd5f3b8b
