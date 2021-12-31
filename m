From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: Add routes from interfaces to [Route] section of .network file
Date: Fri, 31 Dec 2021 00:13:08 +0000
Message-ID: <144590.c1003219172@nixpkgs.nixlore.dev>
In-Reply-To: <144590@nixpkgs.nixlore.dev>
References: <144590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144590#issuecomment-1003219172
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for taking so long.
I added the documentation to the `networking.interfaces.<name>.ipv4.routes` option. Adding it to the ipv6 routes docs is not needed since "The value [Scope=] is not used for IPv6." according to `man systemd.network`.
I altered my previous proposed text slightly ("route scope" -> "scope of the route" and changed the example to `global`). Is the use of `<literal>` appropriate for achieving the same purpose as the ` in GitHub?
Do you think this is ready for merging now?
