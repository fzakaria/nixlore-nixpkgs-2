From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git 2.35.2 breaks nixos-rebuild with flake repo owned by non-root user
Date: Sun, 15 May 2022 14:29:11 +0000
Message-ID: <169193.c1126953159@nixpkgs.nixlore.dev>
In-Reply-To: <169193@nixpkgs.nixlore.dev>
References: <169193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169193#issuecomment-1126953159
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, even when ``safe.directory`` is set to the correct path without trailing slashes, you cannnot build your system when chrooted into it from a live iso. IMO having the ability to repair a system in a broken state is much more important than this potential security risk which is probably in similar variants in many more programs.
