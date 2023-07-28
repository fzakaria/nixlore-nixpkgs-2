From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: invalid opcode in libtiledb.so.2.8
Date: Fri, 28 Jul 2023 11:34:53 +0000
Message-ID: <245400.c1655533664@nixpkgs.nixlore.dev>
In-Reply-To: <245400@nixpkgs.nixlore.dev>
References: <245400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245400#issuecomment-1655533664
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like you should be able to [override](https://github.com/TileDB-Inc/tiledb-feedstock/blob/50897ef10ab4e71b9f01ab329062bdff785a2ad9/recipe/build.sh#L27C4-L27C27) it to force not passing `-mavx2`.
