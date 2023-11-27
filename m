From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Check if `libpng = libpng12` overrides in all-packages.nix are still necessary
Date: Mon, 27 Nov 2023 01:58:28 +0000
Message-ID: <259879.c1827013340@nixpkgs.nixlore.dev>
In-Reply-To: <259879@nixpkgs.nixlore.dev>
References: <259879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259879#issuecomment-1827013340
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would this make sense, or would callPackage ignore the default?
```
, libpng12
, libpng ? libpng12
```

CC @infinisil
