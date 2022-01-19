From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pijul: 1.0.0-alpha.57 -> 1.0.0-beta
Date: Wed, 19 Jan 2022 15:23:36 +0000
Message-ID: <155591.r856956321@nixpkgs.nixlore.dev>
In-Reply-To: <155591@nixpkgs.nixlore.dev>
References: <155591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155591#pullrequestreview-856956321
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
1 package built:
pijul

$ nix-shell /home/fabian/.cache/nixpkgs-review/pr-155591/shell.nix

[nix-shell:~]$ cd ~/Development/Open/

[nix-shell:~/Development/Open]$ rm -r pijul/

[nix-shell:~/Development/Open]$ pijul clone fabian@ssh.pijul.com:pijul/pijul
Downloading changes [==================================================] 756/756                                                                 
           Applying [==================================================] 756/756                                                                 
 Completing changes [                                                  ] 0/0                                                                   

[nix-shell:~/Development/Open]$ cd pijul/

[nix-shell:~/Development/Open/pijul]$ ls
Cargo.lock  Cargo.toml  COPYING      flake.lock  libpijul      pijul         README.md     shell.nix
Cargo.nix   contrib     default.nix  flake.nix   oldshell.nix  pijul-macros  rustfmt.toml

[nix-shell:~/Development/Open/pijul]$ pijul --version
pijul 1.0.0-beta
```

Reviewed-by: fabianhjr <fabianhjr@users.noreply.github.com>
