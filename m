From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.05] pythonPackages.certifi: does not support python2
Date: Sat, 26 Jun 2021 07:23:34 +0000
Message-ID: <127563.c868961627@nixpkgs.nixlore.dev>
In-Reply-To: <127563@nixpkgs.nixlore.dev>
References: <127563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127563#issuecomment-868961627
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking through your system derivation might yield that info.
```
nix-store -q --tree $(nix-instantiate '<nixos/nixos>' -A system)
```
