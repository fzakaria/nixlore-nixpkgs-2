From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Virtualized hosts failing to start guest VM after qemu update 6.0.0 -> 6.1.0
Date: Thu, 21 Oct 2021 20:16:35 +0000
Message-ID: <141596.c948970723@nixpkgs.nixlore.dev>
In-Reply-To: <141596@nixpkgs.nixlore.dev>
References: <141596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141596#issuecomment-948970723
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should keep this open while it's a problem in nixpkgs. The work around of changing the cpu features is clunky as vmTools doesn't expose qemu-common. At the least we could rework vmTools to allow overriding. We should do something before the freeze (#140168) as this issue has broad consequences.
