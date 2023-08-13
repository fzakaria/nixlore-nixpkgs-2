From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mailmanPackages: update
Date: Sun, 13 Aug 2023 20:52:08 +0000
Message-ID: <248713.rc1292854131@nixpkgs.nixlore.dev>
In-Reply-To: <248713.patch.f8a17e4200d3@nixpkgs.nixlore.dev>
References: <248713@nixpkgs.nixlore.dev> <248713.patch.f8a17e4200d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248713#discussion_r1292854131
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/mailman/python.nix b/pkgs/servers/mail/mailman/python.nix
> @@ -1,19 +1,12 @@
> -{ python3, fetchPypi }:
> +{ python3, lib, overlay ? (_: _: {}) }:

optional: python.nix is not longer necessary
