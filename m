From: "randomnetcat" <randomnetcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "kvm version too old" when building disk image for aarch64
Date: Sun, 19 Dec 2021 17:47:17 +0000
Message-ID: <151157.c997432699@nixpkgs.nixlore.dev>
In-Reply-To: <151157@nixpkgs.nixlore.dev>
References: <151157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151157#issuecomment-997432699
X-GitHub-Login: randomnetcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, I get the same error when building anything that relies on kvm virtualization, such as the NixOS tests. Did that use to work previously?

I had forgotten that those used KVM, so I didn't think to try them, and I've never run them before so I have no idea if they used to work.

> I think we can at least conclude that the error is not with make-disk-image.nix.
Thanks for all your help! And sorry for roping you into this when that wasn't the root cause.
