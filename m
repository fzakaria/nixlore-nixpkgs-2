From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.nvidia_x11: 515.86.01, 470.161.03, 390.157
Date: Tue, 22 Nov 2022 22:25:08 +0000
Message-ID: <202417.c1324317082@nixpkgs.nixlore.dev>
In-Reply-To: <202417@nixpkgs.nixlore.dev>
References: <202417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202417#issuecomment-1324317082
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failures are due to the missing open-source utilities, will be fixed once they are published.

This should probably be tagged for `release-22.11` backport, since it fixes the legacy drivers for the kernel releases it ships with.
Ping @jonringer @PedroHLC @superherointj
