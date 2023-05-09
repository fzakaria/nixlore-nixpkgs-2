From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] cling: update to 0.9
Date: Tue, 09 May 2023 08:29:05 +0000
Message-ID: <202114.c1539678935@nixpkgs.nixlore.dev>
In-Reply-To: <202114@nixpkgs.nixlore.dev>
References: <202114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202114#issuecomment-1539678935
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken on darwin
```
       > -- Installing: /nix/store/qjkprp5845bh72y8chqya7vg9mds7kqf-cling-unwrapped-0.9/lib/cmake/cling/ClingTargets-release.cmake
       > -- Installing: /nix/store/qjkprp5845bh72y8chqya7vg9mds7kqf-cling-unwrapped-0.9/lib/cmake/cling/ClingConfig.cmake
       > -- Installing: /nix/store/qjkprp5845bh72y8chqya7vg9mds7kqf-cling-unwrapped-0.9/lib/cmake/clang/ClangTargets.cmake
       > -- Installing: /nix/store/qjkprp5845bh72y8chqya7vg9mds7kqf-cling-unwrapped-0.9/lib/cmake/clang/ClangTargets-release.cmake
       > -- Installing: /nix/store/qjkprp5845bh72y8chqya7vg9mds7kqf-cling-unwrapped-0.9/lib/cmake/clang/ClangConfig.cmake
       > -- Installing: /nix/store/qjkprp5845bh72y8chqya7vg9mds7kqf-cling-unwrapped-0.9/bin/hmaptool
       > cp: cannot stat '/build/clang/tools/cling/tools/Jupyter/kernel': No such file or directory
       > /nix/store/827pva44j6136ja5hqwyjh88wrwjqzw5-stdenv-darwin/setup: line 145: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/49fw8sk6yx2n9m531gjykqdram3mwdrr-cling-unwrapped-0.9.drv'.
error: 1 dependencies of derivation '/nix/store/x116hv8pzhfpfp9xcj6sbnkswg3mn3i8-cling-0.9.drv' failed to build
```
Please fix or mark broken for it.
