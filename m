From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.24.1 -> 0.24.2
Date: Fri, 11 Feb 2022 16:19:53 +0000
Message-ID: <158065.c1036380964@nixpkgs.nixlore.dev>
In-Reply-To: <158065@nixpkgs.nixlore.dev>
References: <158065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158065#issuecomment-1036380964
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```shell-session
error: builder for '/nix/store/dhah3nazhf161y7rb77770khvmsxs8xh-kitty-0.24.2.drv' failed with exit code 2;
       last 10 log lines:
       >     for result in self.emit(name, *args, allowed_exceptions=allowed_exceptions):
       >   File "/nix/store/13z9v2893iapkj12gk47q04w2197gysq-python3.9-sphinx-4.4.0/lib/python3.9/site-packages/sphinx/events.py", line 109, in emit
       >     raise ExtensionError(__("Handler %r for event %r threw an exception") %
       > sphinx.errors.ExtensionError: Handler <function _html_page_context at 0x7ffff3212c10> for event 'html-page-context' threw an exception (exception: [Errno 2] No such file or directory: '/nix/store/pppq4jc77qw9qv4rqghqa32rjdm314hq-python3.9-furo-2022.1.2/lib/python3.9/site-packages/furo/theme/furo/static/styles/furo.css')
       >
       > Extension error (furo):
       > Handler <function _html_page_context at 0x7ffff3212c10> for event 'html-page-context' threw an exception (exception: [Errno 2] No such file or directory: '/nix/store/pppq4jc77qw9qv4rqghqa32rjdm314hq-python3.9-furo-2022.1.2/lib/python3.9/site-packages/furo/theme/furo/static/styles/furo.css')
       > make[1]: *** [Makefile:24: html] Error 2
       > make[1]: Leaving directory '/build/source/docs'
       > make: *** [Makefile:42: html] Error 2
       For full logs, run 'nix log /nix/store/dhah3nazhf161y7rb77770khvmsxs8xh-kitty-0.24.2.drv'.
error: 1 dependencies of derivation '/nix/store/04gk3q6pwi85swx5m03n1l6kn5dnb524-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/04gk3q6pwi85swx5m03n1l6kn5dnb524-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/iwjr675ifzhjhhaw0w3yhvvc505ly7dd-kitty-0.24.2-fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/64x13bxd13bfgmq4wb31rmsaq643hrj9-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/nyjj96agicdb5d2mzl6y1kvbn6v4lsly-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/380igy816cb0cpfzh6nks8i9jmbbkms6-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ibxqikcdv285lwrzjbs61gazq2lz4650-nixos-system-$HOST-22.05.20220210.48d63e9.drv' failed to build
```
I'm assuming related to this open merge request https://github.com/NixOS/nixpkgs/pull/159255
