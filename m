From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anup: fix build on darwin
Date: Sat, 06 Nov 2021 01:20:39 +0000
Message-ID: <144685.c962313570@nixpkgs.nixlore.dev>
In-Reply-To: <144685@nixpkgs.nixlore.dev>
References: <144685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144685#issuecomment-962313570
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Going to merge this since it works for at least some versions of macOS (before it didn't work in no one).

Patches to fix the build on macOS 12.0 can always be done in another PR.

Also, there is the https://discourse.nixos.org/t/nix-macos-monthly/12330 initiative, that once merged should also improve macOS situation (and maybe even fix this issue automatically?).
