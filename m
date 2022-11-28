From: "urlordjames" <urlordjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.05] drogon: 1.8.1 -> 1.8.2
Date: Mon, 28 Nov 2022 00:05:34 +0000
Message-ID: <203165.c1328376249@nixpkgs.nixlore.dev>
In-Reply-To: <203165@nixpkgs.nixlore.dev>
References: <203165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203165#issuecomment-1328376249
X-GitHub-Login: urlordjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have the hardware to test on darwin or ARM, so I don't think I'll be of much help here...  It seems to work fine on x86_64-linux, the build worked on my machine first try (`x86_64 Linux 6.0.9, NixOS, 22.05 (Quokka), 22.05.4270.b68a6a27adb`).  I was also unable to reproduce the crash after rerunning the the tests multiple times on my machine.  Should we remove the platforms which fail from `meta.platforms` and/or open an issue upstream?
