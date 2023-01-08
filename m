From: "ChengduLittleA" <ChengduLittleA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ourpaint: init at 0.1
Date: Sun, 08 Jan 2023 05:48:35 +0000
Message-ID: <209448.c1374716174@nixpkgs.nixlore.dev>
In-Reply-To: <209448@nixpkgs.nixlore.dev>
References: <209448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209448#issuecomment-1374716174
X-GitHub-Login: ChengduLittleA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Keep in mind if you want to port this to other architectures, LaGUI (which is the basis of OurPaint) is designed for little-endian and 64bit systems. Big-endian systems *will not work*, 32 bit systems might work but not verified, and files saved with 32bit LaGUI (even if it works) are probably not readable in 64 bit systems. It's a rather simple backend without much care in cross-architecture portability.
