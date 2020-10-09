From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "terraform-providers: Terraform 0.13 compatibility"
Date: Fri, 09 Oct 2020 10:12:47 +0000
Message-ID: <100071.c706095657@nixpkgs.nixlore.dev>
In-Reply-To: <100071@nixpkgs.nixlore.dev>
References: <100071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100071#issuecomment-706095657
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Blocks unstable-small.

Log from the `tarball` job:

```
unpacking sources
unpacking source archive /nix/store/rn5xfmsrjm6fb54cadbf13jzmlhhsi1d-source
source root is source
patching sources
autoconfPhase
No bootstrap, bootstrap.sh, configure.in or configure.ac. Assuming this is not an GNU Autotools package.
configuring
release name is nixpkgs-21.03pre246312.4da09d369ba
git-revision is 4da09d369baa2200edb9df27fe9c88453b0ea6cf
building
no Makefile, doing nothing
running tests
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
checking Nixpkgs on i686-linux
error: while querying the derivation named 'terraform-with-plugins-0.11.14':
while evaluating the attribute 'buildCommand' of the derivation 'terraform-0.11.14' at /build/source/pkgs/applications/networking/cluster/terraform/default.nix:111:32:
while evaluating 'concatMapStrings' at /build/source/lib/strings.nix:31:25, called from /build/source/pkgs/applications/networking/cluster/terraform/default.nix:64:23:
while evaluating anonymous function at /build/source/pkgs/applications/networking/cluster/terraform/default.nix:64:45, called from undefined position:
attribute 'providerSourceAddress' missing, at /build/source/pkgs/applications/networking/cluster/terraform/default.nix:64:52
build time elapsed:  0m0.121s 0m0.072s 1m54.193s 0m13.378s
builder for '/nix/store/3mjksbr9mq1agj3bxg7hfs8l1g9r9gmr-nixpkgs-tarball-21.03pre246312.4da09d369ba.drv' failed with exit code 1
```
