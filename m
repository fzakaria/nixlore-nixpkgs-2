From: "thomaslepoix" <thomaslepoix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: Fix kmod/modprobe path
Date: Mon, 27 Mar 2023 18:57:56 +0000
Message-ID: <206259.c1485704916@nixpkgs.nixlore.dev>
In-Reply-To: <206259@nixpkgs.nixlore.dev>
References: <206259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206259#issuecomment-1485704916
X-GitHub-Login: thomaslepoix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, would it not be better to make the modprobe's path available to ceph by adding `kmod` as a dependency (through `buildInputs` I guess) instead of hardcoding its path in the source code?
