From: "covert8" <covert8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: Fix kmod/modprobe path
Date: Sun, 23 Apr 2023 08:02:16 +0000
Message-ID: <206259.c1518986976@nixpkgs.nixlore.dev>
In-Reply-To: <206259@nixpkgs.nixlore.dev>
References: <206259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206259#issuecomment-1518986976
X-GitHub-Login: covert8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hello, would it not be better to make the modprobe's path available to ceph by adding `kmod` as a dependency (through `buildInputs` I guess) instead of hardcoding its path in the source code?

Yes it would. Pr has been updated
