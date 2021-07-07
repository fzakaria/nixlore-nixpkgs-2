From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: 3.3.0 -> 3.3.1
Date: Wed, 07 Jul 2021 02:49:10 +0000
Message-ID: <129489.c875228908@nixpkgs.nixlore.dev>
In-Reply-To: <129489@nixpkgs.nixlore.dev>
References: <129489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129489#issuecomment-875228908
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm very interested in this!
People having made the upgrade to fish 3.3.0 and using home manager should see the following warning on activation
```
set: Warning: $PATH entry "/Users/raphael/.nix-profile/bin:/run/current-system/sw/bin:/nix/var/nix/profiles/default/bin:/usr/local/bin:/usr/bin:/usr/sbin:/bin:/sbin" is not valid (No such file or directory)
set: Did you mean 'set PATH $PATH /run/current-system/sw/bin:/nix/var/nix/profiles/default/bin:/usr/local/bin:/usr/bin:/usr/sbin:/bin:/sbin'?
```
Replace with your user name.
This new fish release fixes that.
