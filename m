From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libraspberrypi: build all binaries on 32-bit ARM
Date: Thu, 15 Jun 2023 22:03:45 +0000
Message-ID: <200778.c1593777911@nixpkgs.nixlore.dev>
In-Reply-To: <200778@nixpkgs.nixlore.dev>
References: <200778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200778#issuecomment-1593777911
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased and tested building on x86_64, aarch64, and armv6l cross. I confirmed that all the applications (`raspistill`, `raspivid`, etc.) are present in the armv6l build.
