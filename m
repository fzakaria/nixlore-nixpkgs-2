From: "srid" <srid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC-8.6.5 bootstrap binary installation segfault on musl
Date: Wed, 28 Jul 2021 12:21:41 +0000
Message-ID: <118731.c888264519@nixpkgs.nixlore.dev>
In-Reply-To: <118731@nixpkgs.nixlore.dev>
References: <118731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118731#issuecomment-888264519
X-GitHub-Login: srid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying nixpkgs post this commit, I get 

```
ln: failed to access 'libpython3.9.so.1.0': No such file or directory
```

GHC 8.10 uses Python as a library, which fails to build (libpython apparently is being built statically). More context here: https://github.com/srid/neuron/issues/626#issuecomment-885089407

Not sure what I'm missing ... is there anything in particular to do here?
