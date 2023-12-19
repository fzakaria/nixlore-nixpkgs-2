From: "nesteroff" <nesteroff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: disable NSCD when DNSSEC validation is disabled in timesyncd
Date: Tue, 19 Dec 2023 18:51:32 +0000
Message-ID: <239201.rc1431818122@nixpkgs.nixlore.dev>
In-Reply-To: <239201.rc1428824590@nixpkgs.nixlore.dev>
References: <239201@nixpkgs.nixlore.dev> <239201.rc1428824590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239201#discussion_r1431818122
X-GitHub-Login: nesteroff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-timesyncd-nscd-dnssec.nix b/nixos/tests/systemd-timesyncd-nscd-dnssec.nix
> @@ -0,0 +1,40 @@
> +import ./make-test-python.nix ({ pkgs, ... }:

Sure, I tried to explain why it is needed and how it works. Feel free to suggest any corrections.
