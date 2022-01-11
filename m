From: "larsmoil" <larsmoil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build `darwin.diskdev_cmds` on M1 macbook
Date: Tue, 11 Jan 2022 19:15:19 +0000
Message-ID: <145168.c1010280823@nixpkgs.nixlore.dev>
In-Reply-To: <145168@nixpkgs.nixlore.dev>
References: <145168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145168#issuecomment-1010280823
X-GitHub-Login: larsmoil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@willcohen I tested it by manually replicating the change on my local machine (moving `util-linux` to the array protected by `lib.optionals stdenv.isLinux`) and was able to build. The PR seems fine.
