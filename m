From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: patch CVE-2021-33815 and CVE-2021-38114
Date: Mon, 16 Aug 2021 19:24:06 +0000
Message-ID: <134274.c899760635@nixpkgs.nixlore.dev>
In-Reply-To: <134274@nixpkgs.nixlore.dev>
References: <134274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134274#issuecomment-899760635
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patches seem sensible - neither format's code has seen much (any) significant changes since 4.4.

The DWT check looks like it's checking a fairly universal property for 3-channel DWT images, the dnxhd fix is just adding proper error checking for common ffmpeg internal routines.

(I'd still love it if we had _some_ tests enabled here)
