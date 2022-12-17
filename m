From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Compressed firmware
Date: Sat, 17 Dec 2022 17:30:37 +0000
Message-ID: <172820.c1356346388@nixpkgs.nixlore.dev>
In-Reply-To: <172820@nixpkgs.nixlore.dev>
References: <172820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172820#issuecomment-1356346388
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll add a note that it would be useful for firmware files that aren't handled by the kernel.

For example, Qualcomm modem firmwarey bits being handled by userspace components are expected by default to be present in the firmware load paths for the kernel. I worked around that by using a fresh new bespoke path, but this means care has to be taken that any tool dealing with those knows about it.
