From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building a NixOS system with the linux_rpi* kernels fails with `Module ... not found in directory`
Date: Sun, 09 Jan 2022 19:53:36 +0000
Message-ID: <154163.c1008362877@nixpkgs.nixlore.dev>
In-Reply-To: <154163@nixpkgs.nixlore.dev>
References: <154163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154163#issuecomment-1008362877
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Caused by:
 -  https://github.com/NixOS/nixpkgs/pull/78430

See:
 - https://github.com/NixOS/nixpkgs/issues/109280
 - https://github.com/NixOS/nixpkgs/issues/126755

Workaround:
 - https://github.com/NixOS/nixpkgs/issues/126755#issuecomment-869149243

The `linux_rpi4` kernel has a lot of modules not built, and the way the kernel modules are configured to be included was changed, breaking the non-default use case most of the time.
