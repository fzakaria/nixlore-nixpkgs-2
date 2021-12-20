From: "Cogitri" <Cogitri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] asusctl: init at 4.0.6
Date: Mon, 20 Dec 2021 14:26:57 +0000
Message-ID: <147786.c997972435@nixpkgs.nixlore.dev>
In-Reply-To: <147786@nixpkgs.nixlore.dev>
References: <147786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147786#issuecomment-997972435
X-GitHub-Login: Cogitri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedback @Madouura ! I've added the options to supergfxctl and fixed the paths to modprobe and rmmod. That should fix the last thing you've mentioned re: vfio-pci. I'll have to look into why asusd fails to start, the journald log doesn't really provide much info unfortunatelty
