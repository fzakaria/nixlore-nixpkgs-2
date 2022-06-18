From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nvidia-open: init at 515.43.04
Date: Sat, 18 Jun 2022 03:49:06 +0000
Message-ID: <172660.c1159354275@nixpkgs.nixlore.dev>
In-Reply-To: <172660@nixpkgs.nixlore.dev>
References: <172660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172660#issuecomment-1159354275
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be honest, I need someone knowing the linux firmware loading infrastructure better than me to investigate the null pointer exception. Whether the firmware is compressed or not ought to be transparent to the the driver as it can only do a `request_firmware` call and receive the decompressed firmware. The worst case scenario would be a kernel bug corrupting the firmware on decompression.
