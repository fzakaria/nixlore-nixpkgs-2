From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] melmatcheq.lv2: init at 0.1
Date: Thu, 26 Nov 2020 11:56:35 +0000
Message-ID: <102743.rc530978589@nixpkgs.nixlore.dev>
In-Reply-To: <102743.rc529951965@nixpkgs.nixlore.dev>
References: <102743@nixpkgs.nixlore.dev> <102743.rc529951965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102743#discussion_r530978589
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/melmatcheq.lv2/default.nix b/pkgs/applications/audio/melmatcheq.lv2/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, fetchFromGitHub, xorg, xorgproto, cairo, lv2, pkgconfig }:

Ah, yes, thanks.
Out of curiosity: is there a reason to not do a tree-wide replace of ``pkgconfig`` for ``pkg-config``, except for the alias?
I usually start new pkgs by copying a similar existing one and adapting it, so this kind of error is easy to creep in.
I can't imagine I'm the only one doing this.
