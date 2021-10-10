From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prowlarr: init at 0.1.1.978
Date: Sun, 10 Oct 2021 20:25:11 +0000
Message-ID: <136039.c939547231@nixpkgs.nixlore.dev>
In-Reply-To: <136039@nixpkgs.nixlore.dev>
References: <136039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136039#issuecomment-939547231
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One last question. How do you run the `updateScript` referenced in `passthru`?

```
❯ nix-shell maintainers/scripts/update.nix --argstr package prowlarr                                                             12s root@gaia 22:24:10
these derivations will be built:
  /nix/store/rdm6g3yd6d9m7saq7ygdf1v91yxbagvh-packages.json.drv
building '/nix/store/rdm6g3yd6d9m7saq7ygdf1v91yxbagvh-packages.json.drv'...

Going to be running update for following packages:
 - prowlarr-0.1.1.978

Press Enter key to continue...

Running update for:
 - prowlarr-0.1.1.978: UPDATING ...
 - prowlarr-0.1.1.978: ERROR

--- SHOWING ERROR LOG FOR prowlarr-0.1.1.978 ----------------------

Usage: /etc/nixos/nixpkgs/pkgs/servers/prowlarr/update.sh VERSION
Example: /etc/nixos/nixpkgs/pkgs/servers/prowlarr/update.sh 0.1.1.875


--- SHOWING ERROR LOG FOR prowlarr-0.1.1.978 ----------------------

Packages updated!
```
