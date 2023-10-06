From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_17: init
Date: Fri, 06 Oct 2023 14:03:57 +0000
Message-ID: <258614.c1750736362@nixpkgs.nixlore.dev>
In-Reply-To: <258614@nixpkgs.nixlore.dev>
References: <258614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258614#issuecomment-1750736362
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> From the trace this looks like it ran out of RAM building those two files

I was building it on a server with 256G of RAM and peak RAM usage was around 30G, so that's not an issue. The issue might be with it being 32-bit, address space limit or something related to armv7l arch. Those two tests should be disabled for Aarch32 imo.
