From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glimpse: init at 0.2.0
Date: Tue, 26 Jan 2021 21:07:37 +0000
Message-ID: <103288.c767828342@nixpkgs.nixlore.dev>
In-Reply-To: <103288@nixpkgs.nixlore.dev>
References: <103288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103288#issuecomment-767828342
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 103288` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build and are new build failures:

- glimpse: log was empty
- (glimpsePlugins.gimp): log was empty

1 package built:

- glimpsePlugins.gmic
```
error: --- Error ----------------------------------------------------------------------------------------------------------------------------------------------------------------------- nixbuilder for '/nix/store/0vbvca424p055qyr7qqgibrjrjcwrg0b-python-2.7.18-env.drv' failed with exit code 2; last 1 log lines:                                                                    cannot create directory `/nix/store/k0azjfpdlcdx2rv3akdyxsf3zzxw86p6-python-2.7.18-env/': No such file or directory at /nix/store/gn7c8979lw55dg9np9gly7ylhiakbdim-builder.pl line 235.   error: --- Error ----------------------------------------------------------------------------------------------------------------------------------------------------------------------- nix1 dependencies of derivation '/nix/store/vlqm8d2y02cpainvfj96yxnq8g4xq7m4-glimpse-0.2.0.drv' failed to build 
```
