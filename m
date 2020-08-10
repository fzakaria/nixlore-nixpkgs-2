From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add mkEnabledOption
Date: Mon, 10 Aug 2020 00:12:12 +0000
Message-ID: <94983.c671118677@nixpkgs.nixlore.dev>
In-Reply-To: <94983@nixpkgs.nixlore.dev>
References: <94983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94983#issuecomment-671118677
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `openFirewall` should really be `false` by default, because we want the user to know that they potentially open themselves to the network.

@Infinisil, this example may indeed be a case where `openFirewall` defaulting to `true` is not the wisest default, let it be discussed in the relevant PR. However sometimes it has been decided that `openFirewall` would default to `true`, like in `openssh.openFirewall`: https://github.com/NixOS/nixpkgs/blob/1f19197862ca45da7ad0190e792e0d0f924086ae/nixos/modules/services/networking/ssh/sshd.nix#L161-L163
