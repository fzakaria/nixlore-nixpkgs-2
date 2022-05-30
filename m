From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] procs: unbreak on darwin
Date: Mon, 30 May 2022 15:53:56 +0000
Message-ID: <175471.c1141302398@nixpkgs.nixlore.dev>
In-Reply-To: <175471@nixpkgs.nixlore.dev>
References: <175471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175471#issuecomment-1141302398
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we also fix x64_86-darwin?

``` 
error[E0432]: unresolved import `crate::osx_libproc_bindings::proc_pid_rusage`
  --> /private/tmp/nix-build-procs-0.12.3.drv-0/procs-0.12.3-vendor.tar.gz/libproc/src/libproc/pid_rusage.rs:12:5
   |
12 | use crate::osx_libproc_bindings::proc_pid_rusage;
   |     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^---------------
   |     |                            |
   |     |                            help: a similar name exists in the module: `PROC_PID_RUSAGE`
   |     no `proc_pid_rusage` in `osx_libproc_bindings`
For more information about this error, try `rustc --explain E0432`.
error: could not compile `libproc` due to previous error
```
