From: "sableseyler" <sableseyler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LLVM: Invalid value for `LLVM_INSTALL_PREFIX` due to incorrect number of `get_filename_component` lines in `LLVMConfig.cmake`
Date: Fri, 11 Jun 2021 10:23:47 +0000
Message-ID: <126583.c859478181@nixpkgs.nixlore.dev>
In-Reply-To: <126583@nixpkgs.nixlore.dev>
References: <126583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126583#issuecomment-859478181
X-GitHub-Login: sableseyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisection identified 7869d16 as the commit that introduces the problem. My current best guess as to the specific change in the commit is that it likely has to do with `gnu_install_dirs.patch`.
