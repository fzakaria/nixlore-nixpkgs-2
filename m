From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia drivers with linuxPackages_latest
Date: Tue, 02 May 2023 19:19:55 +0000
Message-ID: <221035.c1532020027@nixpkgs.nixlore.dev>
In-Reply-To: <221035@nixpkgs.nixlore.dev>
References: <221035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221035#issuecomment-1532020027
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just checked myself and the patch indeed fails to apply here. Sadly it seems like the `520` driver release was very short-lived so there isn't an easy update available.

Honestly the easiest fix for now is to use a pre-6.2 linux kernel for now until the `23.05` release at the end of this month. Another option is to cherry-pick the nvidia driver from the master branch and just upgrading the driver for yourself.
