From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfssl: 4.5.0 -> 4.6.0
Date: Wed, 03 Feb 2021 13:53:27 +0000
Message-ID: <111687.c772522144@nixpkgs.nixlore.dev>
In-Reply-To: <111687@nixpkgs.nixlore.dev>
References: <111687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111687#issuecomment-772522144
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The curl package still uses the `.dev` output.

```
pkgs/tools/networking/curl/default.nix
93:    ++ lib.optional wolfsslSupport "--with-wolfssl=${wolfssl.dev}"
```

I'm not sure removing the outputs is desirable, but I don't have a strong opinion about it either. I'm likely the wrong person to review this.
