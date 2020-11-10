From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.audiofile failes to compile
Date: Tue, 10 Nov 2020 03:36:23 +0000
Message-ID: <103215.c724428724@nixpkgs.nixlore.dev>
In-Reply-To: <103215@nixpkgs.nixlore.dev>
References: <103215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103215#issuecomment-724428724
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libstdc++.a` is present in libtool's lib search paths, `sys_lib_search_path_spec`, `compiler_lib_search_dirs` and `compiler_lib_search_path`. Albeit after the directory containing `libstdc++.so` and `libstdc++.la`. I'm not sure if the order is important.
