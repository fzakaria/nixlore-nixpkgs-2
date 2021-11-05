From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: fix systemd-boot keyboard handling lockup
Date: Fri, 05 Nov 2021 07:28:53 +0000
Message-ID: <144422.c961679829@nixpkgs.nixlore.dev>
In-Reply-To: <144422@nixpkgs.nixlore.dev>
References: <144422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144422#issuecomment-961679829
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Status: rebuilding on master with this change results in a working systemd-boot process. I required https://github.com/NixOS/nixpkgs/pull/144429 in order to fix an existing, broken bootloader already on version v249.4. That change or something like it will be required for anyone who is currently broken.
