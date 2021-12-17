From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TLP fails to find config
Date: Fri, 17 Dec 2021 15:25:32 +0000
Message-ID: <150672.c996807946@nixpkgs.nixlore.dev>
In-Reply-To: <150672@nixpkgs.nixlore.dev>
References: <150672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150672#issuecomment-996807946
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are supposed to configure tlp using nix [configuration](https://search.nixos.org/options?channel=21.11&from=0&size=50&sort=relevance&type=packages&query=tlp) files, not by modifying tlp.conf directly.
