From: "holymonson" <holymonson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] use newer libproc.h
Date: Mon, 21 Dec 2020 13:36:14 +0000
Message-ID: <107189.c748976723@nixpkgs.nixlore.dev>
In-Reply-To: <107189@nixpkgs.nixlore.dev>
References: <107189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107189#issuecomment-748976723
X-GitHub-Login: holymonson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build -A pkgs.darwin.Libsystem` is OK, and its contents looks fine but not really tested (mainly `Libsystem-osx-10.12.6/include/libproc.h` updated).
