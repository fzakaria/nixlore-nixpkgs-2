From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: crti.o: No such file or directory
Date: Fri, 05 Nov 2021 17:11:43 +0000
Message-ID: <144615.c962069507@nixpkgs.nixlore.dev>
In-Reply-To: <144615@nixpkgs.nixlore.dev>
References: <144615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144615#issuecomment-962069507
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As an working example would be
```nix
with import <nixpkgs> {};
mkShell {
  buildInputs = [ python3 glibc ];
}
```
above `shell.nix` and run nix-shell.
within nix-shell run
```sh
python3 -m venv venv
. venv/bin/activate
pip3 install fava-investor 
```
will install fava-investor successfully.
