From: "ralph-amissah" <ralph-amissah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dub: 1.30.0 -> 1.32.1
Date: Sat, 03 Jun 2023 17:55:47 +0000
Message-ID: <226813.c1575099029@nixpkgs.nixlore.dev>
In-Reply-To: <226813@nixpkgs.nixlore.dev>
References: <226813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226813#issuecomment-1575099029
X-GitHub-Login: ralph-amissah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please DO NOT Update dub 1.30.0 to any version until issues with local development  with D on nixos are fixed. dub has worked for versions 1.23.0 through 1.30.0 but fails on newer versions starting with 1.31.0. dub 1.32.0 on nixos is broken. dub 1.30.0 works fine. A fix in future versions of dub has been promised (sortof).

Perhaps see: https://forum.dlang.org/thread/mailman.10145.1685112949.31357.digitalmars-d@puremagic.com
dub with nix (issue introduced by dub >= dub-v1.31.0)
