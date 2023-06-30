From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: Make configurePlatforms control env vars instead
Date: Fri, 30 Jun 2023 18:04:19 +0000
Message-ID: <240637.c1614997407@nixpkgs.nixlore.dev>
In-Reply-To: <240637@nixpkgs.nixlore.dev>
References: <240637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240637#issuecomment-1614997407
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: builder for '/nix/store/n00w6vwvzvmfq146mrwd5z0fa6jjvgad-x86_64-unknown-linux-musl-binutils-2.40.drv' failed with exit code 1;
       last 10 log lines:
       >   else true; \
       >   fi; \
       > done
       > make[5]: Leaving directory '/build/binutils-2.40/binutils'
       > make[4]: Leaving directory '/build/binutils-2.40/binutils'
       > make[3]: Leaving directory '/build/binutils-2.40/binutils'
       > make[2]: Leaving directory '/build/binutils-2.40/binutils'
       > make[1]: Leaving directory '/build/binutils-2.40'
       > ln: failed to create symbolic link './include': File exists
       > /nix/store/pa69wwdcick3jgsi5mhx0x04x04z96cm-stdenv-linux/setup: line 144: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/n00w6vwvzvmfq146mrwd5z0fa6jjvgad-x86_64-unknown-linux-musl-binutils-2.40.drv'.
```


`pkgsMusl.binutils` gives a bison build failure
