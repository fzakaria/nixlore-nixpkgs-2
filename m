From: "returntoreality" <returntoreality@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] indilib: fix udev rules
Date: Wed, 04 Oct 2023 18:52:47 +0000
Message-ID: <258667.c1747459185@nixpkgs.nixlore.dev>
In-Reply-To: <258667@nixpkgs.nixlore.dev>
References: <258667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258667#issuecomment-1747459185
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed paths for modprobe as well and made the udev fixups only on Linux, since other platforms do not use udev.
