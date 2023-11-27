From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Give a more useful error message when running non-nix ELF binaries on NixOS
Date: Mon, 27 Nov 2023 18:00:12 +0000
Message-ID: <208187.c1828348259@nixpkgs.nixlore.dev>
In-Reply-To: <208187@nixpkgs.nixlore.dev>
References: <208187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208187#issuecomment-1828348259
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't we try to get this upstream behaviour

```
$ ./binaryfile
ERROR: /lib/ld-linux.so.2: bad ELF interpreter: No such file or directory
```

in all Linux distros, instead of making something bespoke for NixOS?
