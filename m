From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.gcc fails to compile
Date: Sat, 06 Feb 2021 16:46:31 +0000
Message-ID: <111882.c774505355@nixpkgs.nixlore.dev>
In-Reply-To: <111882@nixpkgs.nixlore.dev>
References: <111882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111882#issuecomment-774505355
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for reference, this is the error message:
```
/nix/store/bxx7jx267kcglgf33gdmljp63w9bi5w9-x86_64-unknown-linux-musl-binutils-2.35.1/bin/x86_64-unknown-linux-musl-ld: /nix/store/6smsyg3nwd8wvpdn778dkvx3k45vsjss-x86_64-unknown-linux-musl-stage-final-gcc-10.2.0/lib/gcc/x86_64-unknown-linux-musl/10.2.0/crtbeginT.o: relocation R_X86_64_32 against hidden symbol `__TMC_END__' can not be used when making a shared object
/nix/store/bxx7jx267kcglgf33gdmljp63w9bi5w9-x86_64-unknown-linux-musl-binutils-2.35.1/bin/x86_64-unknown-linux-musl-ld: /nix/store/6smsyg3nwd8wvpdn778dkvx3k45vsjss-x86_64-unknown-linux-musl-stage-final-gcc-10.2.0/lib/gcc/x86_64-unknown-linux-musl/10.2.0/crtend.o: relocation R_X86_64_32 against `.ctors' can not be used when making a shared object; recompile with -fPIC
```
