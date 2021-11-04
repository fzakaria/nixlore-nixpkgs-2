From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable TCP_CONG_ADVANCED
Date: Thu, 04 Nov 2021 18:34:25 +0000
Message-ID: <144641.c961312482@nixpkgs.nixlore.dev>
In-Reply-To: <144641@nixpkgs.nixlore.dev>
References: <144641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144641#issuecomment-961312482
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given we're building *generic kernels* for all platforms, and kernels with as-close-as-possible feature sets, is there a reason this would be enabled only on `aarch64`? Shouldn't this be enabled on *all* platforms? (e.g. Without the conditional.)

I know that it's enabled in the `x86_64` defconfig, but having it re-define it as `=y` here is fine. In addition that would add support for it for all platforms intrinsically.

So yeah, since it's part of the `x86_64` defconfig already, and other distros enable it, I agree with the general principle here that it would be fine to enable for all platforms.
