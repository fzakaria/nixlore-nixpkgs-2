From: "Donaim" <Donaim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cyclone-scheme: include binutils and libck
Date: Fri, 13 Nov 2020 14:21:59 +0000
Message-ID: <103700.c726791278@nixpkgs.nixlore.dev>
In-Reply-To: <103700@nixpkgs.nixlore.dev>
References: <103700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103700#issuecomment-726791278
X-GitHub-Login: Donaim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@siraben  I compiled only the boostrap version for now
```console
$ git clone --recursive https://github.com/justinethier/cyclone-bootstrap.git && cd cyclone-bootstrap
$ nix-shell --packages gcc gnumake libck # did not try with --pure
$ make
```

Now I can compile `test.scm` with `./cyclone -CLNK '-L.' -CP 'echo -I ./include' test.scm`
