From: "elesiuta" <elesiuta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.dash: 2.10.2 -> 2.13.0
Date: Tue, 07 Nov 2023 23:12:56 +0000
Message-ID: <244072.c1800350292@nixpkgs.nixlore.dev>
In-Reply-To: <244072@nixpkgs.nixlore.dev>
References: <244072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244072#issuecomment-1800350292
X-GitHub-Login: elesiuta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR should be reopened and updated because it also contains changes other than the version bump. As it is now (with the version bump, minus the other changes here, on nixos-23.11pre544052.85f1ba3e5167-x86_64-linux.ova), `das`, `picosnitch`, and `python311Packages.dash` all fail to build with

```
error: builder for '/nix/store/fkdmjl37p60nkgil8xl27kiw6nj61h8x-python3.11-dash-2.13.0.drv' failed with exit code 1;
       last 10 log lines:
       > copying dash/nbextension/main.js -> build/bdist.linux-x86_64/wheel/dash-2.13.0.data/data/share/jupyter/nbextensions/dash
       > creating build/bdist.linux-x86_64/wheel/dash-2.13.0.data/data/etc
       > creating build/bdist.linux-x86_64/wheel/dash-2.13.0.data/data/etc/jupyter
       > creating build/bdist.linux-x86_64/wheel/dash-2.13.0.data/data/etc/jupyter/nbconfig
       > creating build/bdist.linux-x86_64/wheel/dash-2.13.0.data/data/etc/jupyter/nbconfig/notebook.d
       > copying dash/nbextension/dash.json -> build/bdist.linux-x86_64/wheel/dash-2.13.0.data/data/etc/jupyter/nbconfig/notebook.d
       > creating build/bdist.linux-x86_64/wheel/dash-2.13.0.data/data/share/jupyter/lab
       > creating build/bdist.linux-x86_64/wheel/dash-2.13.0.data/data/share/jupyter/lab/extensions
       > error: can't copy 'dash/labextension/dist/dash-jupyterlab.tgz': doesn't exist or not a regular file
       > /nix/store/bbxdw4rgwwl3gnajri82yidr1nlsfskf-stdenv-linux/setup: line 1596: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix-store -l /nix/store/fkdmjl37p60nkgil8xl27kiw6nj61h8x-python3.11-dash-2.13.0.drv'.
error: 1 dependencies of derivation '/nix/store/n4gjaw5v4rcnqgv3nldpq2d7yklcyhrv-das-0.3.8.drv' failed to build
```
