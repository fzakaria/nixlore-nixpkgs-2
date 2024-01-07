From: "ErrorNoInternet" <ErrorNoInternet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirtd.service is restarted when activating the system config?
Date: Sun, 07 Jan 2024 14:38:44 +0000
Message-ID: <92764.c1880077555@nixpkgs.nixlore.dev>
In-Reply-To: <92764@nixpkgs.nixlore.dev>
References: <92764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92764#issuecomment-1880077555
X-GitHub-Login: ErrorNoInternet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also seems to happen with snapper-cleanup.service and snapperd.service

Edit: and since I have btrfs qgroups, every time snapper-cleanup or snapperd restarts, my disk and CPU usage goes to 100% for a few minutes.
