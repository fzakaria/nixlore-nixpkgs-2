From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: packagekit service crashes in nixos-22.05
Date: Sat, 18 Jun 2022 18:02:28 +0000
Message-ID: <178163.c1159525545@nixpkgs.nixlore.dev>
In-Reply-To: <178163@nixpkgs.nixlore.dev>
References: <178163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178163#issuecomment-1159525545
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed a difference between my two NixOS 22.05 systems (working vs non-working). The non-working one had a package installed with `nix-env`. Once I removed that packagekit no longer crashes!

I can reproduce the issue by installing something with `nix-env` again, for example `nix-env -i htop`.
