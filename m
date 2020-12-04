From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Install from live cd media
Date: Fri, 04 Dec 2020 00:13:26 +0000
Message-ID: <105838.c738465273@nixpkgs.nixlore.dev>
In-Reply-To: <105838@nixpkgs.nixlore.dev>
References: <105838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105838#issuecomment-738465273
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another issue could be different version of Nixpkgs - to increase your chances of successfully substituting all packages from the Live media, you need to use the same Nixpkgs version that was used to build the media (hint: `nixos-version --revision` will show you the Git revision that was used in producing the system you're running, this should work on a Live ISO too)
