From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin opensource packages are no longer available
Date: Tue, 15 Nov 2022 23:19:17 +0000
Message-ID: <201348.c1316002000@nixpkgs.nixlore.dev>
In-Reply-To: <201348@nixpkgs.nixlore.dev>
References: <201348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201348#issuecomment-1316002000
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The files are there, but the hashes don't seem to match:
```
error: hash mismatch in fixed-output derivation '/nix/store/97mpz3g7vb4lppnx9qjqm6lzh4i0794j-bootstrap_cmds-121.tar.gz.drv':
         specified: sha256-2w3a8RDyOIUrA7q9StWqZLY2I3Fl4ORnWL0pozllfCU=
            got:    sha256-dJmwRgUoBilkfgEeebsJBTbB/YqSHPtSrbifLSN/62E=
error: hash mismatch in fixed-output derivation '/nix/store/xm511ckrrry02h9lz9qvykslz2lv1c1g-dyld-433.5.tar.gz.drv':
         specified: sha256-E+Nw7RLBN/AVOpa6sS4dRoltsH+KQLrGsFKVhc6skmA=
            got:    sha256-JmKnOZtBPf96zEx7vhYHLBSTOPyKN71IdYE3R0IeJww=
error: hash mismatch in fixed-output derivation '/nix/store/26xsr9mk5kn5s725pv0g0406m11fjj5q-ICU-66108.tar.gz.drv':
         specified: sha256-HeJ7DLeDFzlYl5ZLu5xi2dVOn7akSuU6lX/yi71n5rQ=
            got:    sha256-p3CYITMljHVuwijeYnUbKaIWp/xPC4/hg1G1lO6PlFU=
error: hash mismatch in fixed-output derivation '/nix/store/la3mhpmx6p7rihvvg8rrr36mf2gr4abl-libiconv-50.tar.gz.drv':
         specified: sha256-nlqgZNZHhqKJRN6eAqn5uEpS9O9+H7ThCgVNjb6B5b0=
            got:    sha256-ZzPFkchK3EU95UQUVVrR0t8iilhi/VnIkjjtP6KT2oI=
```
