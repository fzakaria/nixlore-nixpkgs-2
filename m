From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wine WOW builds don't support 32-bit gstreamer
Date: Wed, 25 May 2022 02:37:58 +0000
Message-ID: <132352.c1136660440@nixpkgs.nixlore.dev>
In-Reply-To: <132352@nixpkgs.nixlore.dev>
References: <132352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132352#issuecomment-1136660440
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still relevant. In particular, I discovered this because EA's Origin crashes after running for a while due to errors like `(wine:1436525): GStreamer-WARNING **: 18:13:19.092: Failed to load plugin [...] Wrong ELF class: ELFCLASS64`.
