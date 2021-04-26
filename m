From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/unifi-video module and supporting packages
Date: Mon, 26 Apr 2021 05:56:26 +0000
Message-ID: <120297.c826527112@nixpkgs.nixlore.dev>
In-Reply-To: <120297@nixpkgs.nixlore.dev>
References: <120297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120297#issuecomment-826527112
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've seen some software be removed as upstream didn't maintain it and it became insecure to use. (see pkgs/top-level/aliases.nix)

Another solution would be to put the package in it's own nix flake so users that still require the software can download and install it by adding the flake to their system configuration.
