From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: _moveLib64 error: rmdir: failed to remove $out/lib64: Directory not empty
Date: Wed, 01 Feb 2023 11:56:40 +0000
Message-ID: <213843.c1411937265@nixpkgs.nixlore.dev>
In-Reply-To: <213843@nixpkgs.nixlore.dev>
References: <213843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213843#issuecomment-1411937265
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`rmdir` fails because of `mv --no-clobber`

> libdwarf.a already exists in $out/lib, so `mv --no-clobber` will not move libdwarf.a
