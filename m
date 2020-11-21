From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: Shrink closure by disabling zfs by default
Date: Sat, 21 Nov 2020 20:02:11 +0000
Message-ID: <104490.c731629394@nixpkgs.nixlore.dev>
In-Reply-To: <104490@nixpkgs.nixlore.dev>
References: <104490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104490#issuecomment-731629394
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed it won't. Maybe a nixos-specific patch to try /run/booted-system and fall back to PATH would make sense. I don't currently have the capacity to implement that though.
