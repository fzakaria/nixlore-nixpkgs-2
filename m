From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib: add /usr to pathsNeededForBoot
Date: Sat, 20 Nov 2021 08:20:48 +0000
Message-ID: <146142.c974614794@nixpkgs.nixlore.dev>
In-Reply-To: <146142@nixpkgs.nixlore.dev>
References: <146142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146142#issuecomment-974614794
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should just silence the error from `systemd-remount-fs` during boot, as described in https://github.com/NixOS/nixpkgs/issues/146115, no?
