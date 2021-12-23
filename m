From: "babbaj" <babbaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Corrupt files in /var/lib/nixos/ cause NixOS to fail to boot
Date: Thu, 23 Dec 2021 08:33:18 +0000
Message-ID: <151865.c1000132298@nixpkgs.nixlore.dev>
In-Reply-To: <151865@nixpkgs.nixlore.dev>
References: <151865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151865#issuecomment-1000132298
X-GitHub-Login: babbaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried reproducing it and it seems to actually be a combination of this and /etc/passed being corrupted causing nixos to fail
