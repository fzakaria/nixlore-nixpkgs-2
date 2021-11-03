From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: add {pre,post}StartElevated
Date: Wed, 03 Nov 2021 13:41:22 +0000
Message-ID: <144444.c959106131@nixpkgs.nixlore.dev>
In-Reply-To: <144444@nixpkgs.nixlore.dev>
References: <144444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144444#issuecomment-959106131
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/144174#discussion_r741922906

tl;dr

> When there was a convenient option (PermissionsStartOnly = true;) almost every single NixOS module used it, even when there was absolutely no need to. Forcing developers to think and learn the proper way to do things seems like a good idea to me in exchange for 1 in 100 modules needing an inconvenient use of ExecStartPre = "+" + (pkgs.writeScript "init.sh" "code to run as root")
