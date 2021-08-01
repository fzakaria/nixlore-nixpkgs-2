From: "JJJollyjim" <JJJollyjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unstable/unstable-small boot tests blocked due to alsa-firmware failing `nix verify`
Date: Sun, 01 Aug 2021 09:04:17 +0000
Message-ID: <132286.c890480558@nixpkgs.nixlore.dev>
In-Reply-To: <132286@nixpkgs.nixlore.dev>
References: <132286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132286#issuecomment-890480558
X-GitHub-Login: JJJollyjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah of course, the VM isn't actually doing the build it's presumably getting it from the same place as the host. Which means something spookier is going on...
