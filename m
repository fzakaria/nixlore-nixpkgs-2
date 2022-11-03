From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: Set CONFIG_NO_HZ_FULL=y.
Date: Thu, 03 Nov 2022 00:47:55 +0000
Message-ID: <198666.c1301528604@nixpkgs.nixlore.dev>
In-Reply-To: <198666@nixpkgs.nixlore.dev>
References: <198666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198666#issuecomment-1301528604
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Wow, this is... unexpected. This setting should not break anything. Is `CONFIG_NO_HZ_IDLE=y` set on the i686-linux kernels? Do you have anything I can look at to try to figure out why or what happened?
