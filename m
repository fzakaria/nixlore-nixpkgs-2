From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: etesync-dav's dependencies fail to build
Date: Sat, 29 Apr 2023 15:24:09 +0000
Message-ID: <206852.c1528811890@nixpkgs.nixlore.dev>
In-Reply-To: <206852@nixpkgs.nixlore.dev>
References: <206852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206852#issuecomment-1528811890
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I try to install it from unstable I also get an error, albeit a different one:
```
building the system configuration...
error: builder for '/nix/store/4q1yghkj9l64aq25wmxm0ndkwxdsknxb-etesync-dav-0.32.1.drv' failed with exit code 1;
       last 10 log lines:
       > setting SOURCE_DATE_EPOCH to timestamp 1642493794 of file etesync-dav-0.32.1/setup.cfg
       > patching sources
       > configuring
       > no configure script, doing nothing
       > building
       > Executing setuptoolsBuildPhase
       > error in etesync-dav setup command: 'install_requires' must be a string or list of strings containing valid project/version requirement specifiers; Expected end or semicolon (after version specifier)
       >     types-setuptools>=50.0.0pyobjc-framework-Cocoa>=7.0.0 ; sys_platform=="darwin"
       >                     ~~~~~~~~^
       > /nix/store/kk3qbkyrski18j8fwrpd5dgvplbdz7b2-stdenv-linux/setup: line 1594: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/4q1yghkj9l64aq25wmxm0ndkwxdsknxb-etesync-dav-0.32.1.drv'.
```
