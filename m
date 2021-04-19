From: "HexF" <HexF@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrading to Linux Kernel 5.10 destroys performance
Date: Mon, 19 Apr 2021 04:05:31 +0000
Message-ID: <119842.c822150596@nixpkgs.nixlore.dev>
In-Reply-To: <119842@nixpkgs.nixlore.dev>
References: <119842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119842#issuecomment-822150596
X-GitHub-Login: HexF
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to have something to do with `intel_pstate` defaulting to passive mode on kernel 5.8+

see https://www.reddit.com/r/linux/comments/ihdozd/linux_kernel_58_defaults_to_passive_mode_for/
