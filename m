From: "cebaa" <cebaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: citrix_workspace issues
Date: Sat, 20 Jun 2020 20:09:45 +0000
Message-ID: <89806.c647040392@nixpkgs.nixlore.dev>
In-Reply-To: <89806@nixpkgs.nixlore.dev>
References: <89806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89806#issuecomment-647040392
X-GitHub-Login: cebaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 

> Just check out my branch, build citrix locally and test it :)

OK, so something like:

```
$ git clone https://github.com/Ma27/nixpkgs --branch citrix-workspace --single-branch /tmp/nixpkgs
$ nix-env -f /tmp/nixpkgs -iA citrix-workspace
```

Or did you mean something like [Using nix-shell for package development
](https://nixos.wiki/wiki/Nixpkgs/Create_and_debug_packages#Using_nix-shell_for_package_development)

```
$ git clone https://github.com/Ma27/nixpkgs --branch citrix-workspace --single-branch /tmp/nixpkgs
$ nix-shell /tmp/nixpkgs -A citrix_workspace
```
