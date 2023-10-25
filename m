From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onagre: fix add dependencies and wrap binary
Date: Wed, 25 Oct 2023 07:23:18 +0000
Message-ID: <235072.c1778666582@nixpkgs.nixlore.dev>
In-Reply-To: <235072@nixpkgs.nixlore.dev>
References: <235072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235072#issuecomment-1778666582
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built this PR with `nixpkgs-review pr 235072`, now Onagre runs for me under XFCE on a KVM virtual machine.

It doesn't show any output, though. When compositing is enabled in Settings => Window Manager Tweaks => Compositor, it shows nothing at all. When compositing is disabled, it shows a black rectangle.

Nevertheless, it kind of works. The task bar shows the "onagre" window. I can type `mousepad`, and Onagre starts Mousepad.
