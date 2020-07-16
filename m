From: "bennyandresen" <bennyandresen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvm{8,11}-ce: init at 20.1.0
Date: Thu, 16 Jul 2020 17:19:11 +0000
Message-ID: <93139.c659553517@nixpkgs.nixlore.dev>
In-Reply-To: <93139@nixpkgs.nixlore.dev>
References: <93139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93139#issuecomment-659553517
X-GitHub-Login: bennyandresen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I found an error:
> 
> ```
> /nix/store/1kx44zs01d9ksibdxk3gi15akq5i8nfg-graalvm11-ce-20.1.0/lib/installer/bin/gu --help
> /nix/store/1kx44zs01d9ksibdxk3gi15akq5i8nfg-graalvm11-ce-20.1.0/lib/installer/bin/gu: error while loading shared libraries: libstdc++.so.6: cannot open shared object file: No such file or directory
> ```

thanks! fixed in latest push.
