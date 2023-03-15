From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/test-driver: fix allow_reboot
Date: Wed, 15 Mar 2023 12:14:01 +0000
Message-ID: <221251.c1469896825@nixpkgs.nixlore.dev>
In-Reply-To: <221251@nixpkgs.nixlore.dev>
References: <221251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221251#issuecomment-1469896825
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fear that having the user to manage the idea that "the `Machine` object is still *connected* to the process in the right ways" is already too much of an implementation-detail bleeding through the interface.
If we would detect the event that the VM is gone so that the `Machine` object reinitializes the right things, that would be the best way, I am sure.
