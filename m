From: "BrianNormant" <BrianNormant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ath11k wireless subsystem times out
Date: Fri, 13 Feb 2026 00:00:24 +0000
Message-ID: <123025.c3894047086@nixpkgs.nixlore.dev>
In-Reply-To: <123025@nixpkgs.nixlore.dev>
References: <123025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123025#issuecomment-3894047086
X-GitHub-Login: BrianNormant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue.

Running `modprobe -r ath11k_pci` then `modprobe ath11k_pci` solve the problem.

But the kernel randomly crashes when running modprobe -r. It can be seen with the caps locks key blinking and the entire system being completely frozen.
