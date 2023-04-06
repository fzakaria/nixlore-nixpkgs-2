From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: fix zink by patching RPATH so it finds libvulkan.so
Date: Thu, 06 Apr 2023 09:39:49 +0000
Message-ID: <224857.c1498774065@nixpkgs.nixlore.dev>
In-Reply-To: <224857@nixpkgs.nixlore.dev>
References: <224857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224857#issuecomment-1498774065
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uh well, OK.  The missing reference wasn't even reported by `ldd -r path/to/zink_dri.so` so this is just hard to anticipate.  They probably use just `dlopen()` during runtime :-(
