From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] locate.nix: write /etc/updatedb.conf
Date: Sun, 28 Mar 2021 20:48:21 +0000
Message-ID: <117890.c808957040@nixpkgs.nixlore.dev>
In-Reply-To: <117890@nixpkgs.nixlore.dev>
References: <117890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117890#issuecomment-808957040
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why do you need this?

i wanted to abuse `locate.nix` to

> Motivation for this change
>
> 1\. allow to run `sudo updatedb` manually, using the config file `/etc/updatedb.conf`
> the config file is only used by `pkgs.mlocate`, not by `pkgs.findutils`

which is shorter than `sudo systemctl start update-locatedb`
and this way i can use `sudo updatedb --verbose` to test the prune options and make update faster
