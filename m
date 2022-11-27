From: "alexbakker" <alexbakker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Since systemd-251.3 mdadm doesn't start at boot time
Date: Sun, 27 Nov 2022 16:27:26 +0000
Message-ID: <196800.c1328285221@nixpkgs.nixlore.dev>
In-Reply-To: <196800@nixpkgs.nixlore.dev>
References: <196800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196800#issuecomment-1328285221
X-GitHub-Login: alexbakker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing this as well after updating to the 22.11 beta. Your setup appears to be very similar to mine, with the main difference being that I don't use LVM. Did you ever figure out a workaround for this by any chance?

(And if not, would this qualify as a release blocker? I imagine anyone using a combination of LUKS and RAID is going to get bitten by this)
