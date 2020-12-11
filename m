From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spdlog: use nixpkgs' fmt instead of bundled one
Date: Fri, 11 Dec 2020 13:44:06 +0000
Message-ID: <106480.c743199828@nixpkgs.nixlore.dev>
In-Reply-To: <106480@nixpkgs.nixlore.dev>
References: <106480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106480#issuecomment-743199828
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92, I disagree. ``lizardfs`` seems to be related to old ``fmt`` API references, that aren't in the newer, non-bundled version:

See error from above, shortened for readability
> ```
> /nix/store/...-glibc-2.32-dev/include/bits/string_fortified.h:34: undefined reference to `fmt::v7::detail::basic_data<void>::digits'
> /nix/store/...-binutils-2.31.1/bin/ld: CMakeFiles/lizardfs.dir/file_info.cc.o:/nix/store/...-glibc-2.32-dev/include/bits/string_fortified.h:34: more undefined references to `fmt::v7::detail::basic_data<void>::digits' follow
> ```
