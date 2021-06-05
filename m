From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hashedMirrors are trusted return correct data
Date: Sat, 05 Jun 2021 15:44:19 +0000
Message-ID: <125792.c855257621@nixpkgs.nixlore.dev>
In-Reply-To: <125792@nixpkgs.nixlore.dev>
References: <125792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125792#issuecomment-855257621
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

http/s: I expect the main motivation for switching would be privacy.  As it is now, any on-path attackers could see what you download (on success) or at least hashes of what you fail to download. (Though not parts substituted from https://cache.nixos.org and those should be the majority.)
