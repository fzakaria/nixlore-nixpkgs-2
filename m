From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/security/wrappers: simplifications and a fix for #98863
Date: Wed, 16 Nov 2022 20:32:35 +0000
Message-ID: <199599.c1317632795@nixpkgs.nixlore.dev>
In-Reply-To: <199599@nixpkgs.nixlore.dev>
References: <199599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199599#issuecomment-1317632795
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>>  being able to rebuild nixos workout network access: It means that one does not need to download any packages to install a basic nixos (i.e. gcc/binutils) but instead it works from the installer itself. But I think in general the idea was that the installation closure should not also include a full stdenv with all its tools.
>
>I'm confused how that would be relevant _for this change_:

Not for the current version; it was me whining about compiling afresh a new wrapper for each target.
