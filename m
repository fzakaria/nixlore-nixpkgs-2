From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] findimagedupes: init at 2.19.1
Date: Tue, 16 Nov 2021 13:47:01 +0000
Message-ID: <144306.c970290412@nixpkgs.nixlore.dev>
In-Reply-To: <144306@nixpkgs.nixlore.dev>
References: <144306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144306#issuecomment-970290412
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 little call for help:
my problem here is to add Perl-Bindings for "GraphicsMagick".
The commands are copied from an Arch-Linux script.
Currently my _bad_ idea is to copy the resulting files to "graphicsmagick.dev" and in another Perl package i use `cp -r ${pkgs.graphicsmagick.dev} $out`
the problem is, that the resulting paths are messed up. Any idea on how to generate this in a better way.
The rest of the PR seems to work.
