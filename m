From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parsec-bin: init at 150_28
Date: Mon, 10 Oct 2022 20:37:49 +0000
Message-ID: <194656.c1273797592@nixpkgs.nixlore.dev>
In-Reply-To: <194656@nixpkgs.nixlore.dev>
References: <194656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194656#issuecomment-1273797592
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to start, but I am seeing the following errors in the console:

```
[nix-shell:~/.cache/nixpkgs-review/pr-194656]$ parsecd
[D 2022-10-10 21:36:46] log: Parsec release (150-85c)
[D 2022-10-10 21:36:46] MTY_SOLoad: libssl.so.1.1: cannot open shared object file: No such file or directory
[D 2022-10-10 21:36:46] MTY_SOLoad: 'dlopen' failed to find 'libssl.so.1.1'
[D 2022-10-10 21:36:46] MTY_SOLoad: libssl.so.1.0.0: cannot open shared object file: No such file or directory
[D 2022-10-10 21:36:46] MTY_SOGetSymbol: /nix/store/sxccd6nic47zmbnb9hfmmai7bhzzycxl-openssl-3.0.5/lib/libssl.so.3: undefined s
[D 2022-10-10 21:36:46] MTY_SOGetSymbol: 'dlsym' failed to find 'SSL_get_peer_certificate'
```

Are they supposed to happen @arcnmx ?
