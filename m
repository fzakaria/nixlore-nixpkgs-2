From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cemu: fix build
Date: Tue, 09 Mar 2021 13:54:39 +0000
Message-ID: <114577.c793929071@nixpkgs.nixlore.dev>
In-Reply-To: <114577@nixpkgs.nixlore.dev>
References: <114577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114577#issuecomment-793929071
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```ShellSession
builder for '/nix/store/4b29pw928jgm43pn33apf3fnnyakwvsm-CEmu-1.3.drv' failed with exit code 3; last 10 log lines:
       /nix/store/n63cxjv3wylh1094x52gyk4flsnh0n2b-libarchive-3.5.1-lib/lib
   /nix/store/84p32pj92xdji1rzcx3m78qcg5zknjmp-libusb-compat-0.1.7/lib
    /nix/store/3wwfb12b0d6rvnrybxx5r667kl56z62c-clang-7.1.0/lib
    /nix/store/hc44758rqfmm08m4fl79ycvicf1wz52y-clang-7.1.0-lib/lib
        /nix/store/v5vd9k28hsmj826nr0sx48ajyh7wfqf1-Libsystem-1238.60.2/lib
  Framework search paths:
  ld: library not found for -lc++
  clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
  ===================
  Maybe you forgot to setup the environment?
```
