From: "elohmeier" <elohmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boot.initrd.systemd: make TPM2 modules optional
Date: Mon, 03 Jul 2023 12:52:54 +0000
Message-ID: <207969.c1618205087@nixpkgs.nixlore.dev>
In-Reply-To: <207969@nixpkgs.nixlore.dev>
References: <207969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207969#issuecomment-1618205087
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your feedback. The previous attempt didn't actually work. I've added a new approach with a option `boot.initrd.systemd.enableTpm2` as suggested in the comments.
