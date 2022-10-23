From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc: upgrade aarch64-linux default from 9 to 11
Date: Sun, 23 Oct 2022 03:04:04 +0000
Message-ID: <167726.c1287990787@nixpkgs.nixlore.dev>
In-Reply-To: <167726@nixpkgs.nixlore.dev>
References: <167726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167726#issuecomment-1287990787
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am able to confirm that these commits specifically fix `pkgs.icu`. If I just change GCC's version it does not build and gives the same errors I posted earlier. I will give `protobuf` a try too. The stdenv built fine for me, not sure exactly how `dejagnu` relates. Is this GCC's own test suite failing? Is that run by default?
