From: "aktaboot" <aktaboot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install script 'mount: command not found'
Date: Wed, 08 Mar 2023 21:36:02 +0000
Message-ID: <220211.c1460908661@nixpkgs.nixlore.dev>
In-Reply-To: <220211@nixpkgs.nixlore.dev>
References: <220211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220211#issuecomment-1460908661
X-GitHub-Login: aktaboot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if it helps, `mount` on host was both in `/usr/bin` and in `/bin`, but I think we should not rely on host having/providing `mount`
