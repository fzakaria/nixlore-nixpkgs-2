From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ytmdesktop: init at 1.13.0
Date: Thu, 20 May 2021 21:30:51 +0000
Message-ID: <123829.r664912863@nixpkgs.nixlore.dev>
In-Reply-To: <123829@nixpkgs.nixlore.dev>
References: <123829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123829#pullrequestreview-664912863
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you need to add an entry to `pkgs/top-level/all-packages.nix` for this to be discoverable:

```
Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/123829

$ nix-shell /home/jon/.cache/nixpkgs-review/pr-123829/shell.nix
```
