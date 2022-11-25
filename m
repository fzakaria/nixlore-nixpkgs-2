From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: extra-utils/util-linux: not reproducible
Date: Fri, 25 Nov 2022 09:00:55 +0000
Message-ID: <201145.c1327179964@nixpkgs.nixlore.dev>
In-Reply-To: <201145@nixpkgs.nixlore.dev>
References: <201145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201145#issuecomment-1327179964
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if we focus on `libblkid.so.1` for a while, it seems that one comes from `util-linuxMinimal.lib` - does `strings $(nix-build . -A util-linuxMinimal.lib)/lib/libblkid.so | grep dcget` show dcgettext for either of those commits for you? For me it's never there.
