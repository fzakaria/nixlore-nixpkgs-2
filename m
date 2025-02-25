From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-firmware is really big
Date: Tue, 25 Feb 2025 16:00:34 +0000
Message-ID: <148197.c2682493792@nixpkgs.nixlore.dev>
In-Reply-To: <148197@nixpkgs.nixlore.dev>
References: <148197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148197#issuecomment-2682493792
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's the uncompressed size.  NixOS installations should use a compressed variant of that.  I haven't looked in-depth, but on a 24.11 installation I get about 0.5 G for that thing in OS closure (`linux-firmware-$date-zstd`).
