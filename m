From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build the large Terminus font into the kernel
Date: Sun, 22 Jan 2023 12:44:30 +0000
Message-ID: <210205.c1399475470@nixpkgs.nixlore.dev>
In-Reply-To: <210205@nixpkgs.nixlore.dev>
References: <210205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210205#issuecomment-1399475470
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As of 5.3 ([commit](https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=dfd19a5004eff03755967086aa04254c3d91b8ec)), the kernel includes a simple heuristic to select a larger font at higher resolutions, so the hidpi module now relies on that rather than the flaky userspace setting.

I'm on Linux 6.1.6 and tested this PR by setting `hardware.video.hidpi.enable = true` and leaving `console.font` unset (default to be `null` in this PR), but the Linux console font looks still as small to me. Is there any other options should be tweaked to make it work? The DPI of my laptop is about 157.
