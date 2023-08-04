From: "dan4ik605743" <dan4ik605743@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode.fhs: won't start first time
Date: Fri, 04 Aug 2023 05:58:41 +0000
Message-ID: <246509.c1665055033@nixpkgs.nixlore.dev>
In-Reply-To: <246509@nixpkgs.nixlore.dev>
References: <246509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246509#issuecomment-1665055033
X-GitHub-Login: dan4ik605743
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 



> I am not using the fhs version. Here is the last log messages when it crashes (randomly when I create a new window)
> 
> ```
> [0803/174336.475636:ERROR:elf_dynamic_array_reader.h(64)] tag not found
> [0803/174336.476912:ERROR:process_memory_range.cc(75)] read out of range
> [0803/174336.498380:ERROR:directory_reader_posix.cc(42)] opendir /home/aacebedo/.config/Code/Crashpad/attachments/b588bf76-a1af-4971-89b3-a83e2e45862f: No such file or directory (2)
> [0803/174336.512940:ERROR:http_transport_libcurl.cc(118)] dlopen:libcurl.so: cannot open shared object file: No such file or directory
> [0803/174336.512993:ERROR:http_transport_libcurl.cc(118)] dlopen:libcurl-gnutls.so.4: cannot open shared object file: No such file or directory
> [0803/174336.513001:ERROR:http_transport_libcurl.cc(118)] dlopen:libcurl-nss.so.4: cannot open shared object file: No such file or directory
> [0803/174336.513007:ERROR:http_transport_libcurl.cc(118)] dlopen:libcurl.so.4: cannot open shared object file: No such file or directory
> ```

With fhs versions everything ends with 
ERROR:process_memory_range.cc(75)]
