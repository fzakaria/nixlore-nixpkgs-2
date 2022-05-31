From: "jsoo1" <jsoo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libbpf: Use kernel sources instead of mirror
Date: Tue, 31 May 2022 17:12:33 +0000
Message-ID: <175622.c1142400258@nixpkgs.nixlore.dev>
In-Reply-To: <175622@nixpkgs.nixlore.dev>
References: <175622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175622#issuecomment-1142400258
X-GitHub-Login: jsoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The default (5.15). I expect you turned off sandboxing. That might also be contributing e.g. to (header) version mismatches in other builds and other impurities.
> 
> ```
>        >   GEN     bpf_helper_defs.h
>        > sh: /build/linux-5.15.43/scripts/bpf_doc.py: /usr/bin/env: bad interpreter: No such file or directory
>        > make[1]: *** [Makefile:161: bpf_helper_defs.h] Error 126
> ```

Yep, that is it.
