From: "mjsir911" <mjsir911@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] php.buildEnv: Provide a `dev` output with utilities pointing to us
Date: Sun, 23 May 2021 13:08:20 +0000
Message-ID: <123535.c846560626@nixpkgs.nixlore.dev>
In-Reply-To: <123535@nixpkgs.nixlore.dev>
References: <123535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123535#issuecomment-846560626
X-GitHub-Login: mjsir911
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting this error with the latest:
```nix
(pkgs.php80.withExtensions ({all, ...}: with all; [tokenizer]))
/nix/store/2j6ikpjsd8iz3kygdm3nqw821k16b8i3-php-with-extensions-8.0.5.drv
```

```sh
$ nix build /nix/store/2j6ikpjsd8iz3kygdm3nqw821k16b8i3-php-with-extensions-8.0.5.drv
builder for '/nix/store/2j6ikpjsd8iz3kygdm3nqw821k16b8i3-php-with-extensions-8.0.5.drv' failed with exit code 1; last 1 log lines:
  /nix/store/xz78aaqmmhdfrmghj0zwb7fykax3a09x-hook/nix-support/setup-hook: line 109: flagsBefore: unbound variable
[1 built (1 failed), 88 copied (204.6 MiB), 42.4 MiB DL]
error: build of '/nix/store/2j6ikpjsd8iz3kygdm3nqw821k16b8i3-php-with-extensions-8.0.5.drv' failed
```
