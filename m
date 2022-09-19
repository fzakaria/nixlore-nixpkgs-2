From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia_18: init at 1.8.1
Date: Mon, 19 Sep 2022 14:16:59 +0000
Message-ID: <191926.c1251086449@nixpkgs.nixlore.dev>
In-Reply-To: <191926@nixpkgs.nixlore.dev>
References: <191926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191926#issuecomment-1251086449
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tree diff against the binary distribution, the symlinks for system libraries are patched out.
```
1c1
< /nix/store/ca4hhym3f57vpmhgvylvqp86cmz9gbis-julia-bin-1.8.1
---
> /nix/store/xll9dwfanhdbgz0wdpns5xljqh4as4mi-julia-1.8.1
51,53d50
< │   │   ├── libatomic.so -> libatomic.so.1.2.0
< │   │   ├── libatomic.so.1 -> libatomic.so.1.2.0
< │   │   ├── libatomic.so.1.2.0
74,76d70
< │   │   ├── libcurl.so -> libcurl.so.4.8.0
< │   │   ├── libcurl.so.4 -> libcurl.so.4.8.0
< │   │   ├── libcurl.so.4.8.0
78,93d71
< │   │   ├── libgcc_s.so.1
< │   │   ├── libgfortran.so -> libgfortran.so.5.0.0
< │   │   ├── libgfortran.so.5 -> libgfortran.so.5.0.0
< │   │   ├── libgfortran.so.5.0.0
< │   │   ├── libgit2.so -> libgit2.so.1.3
< │   │   ├── libgit2.so.1.3 -> libgit2.so.1.3.0
< │   │   ├── libgit2.so.1.3.0
< │   │   ├── libgmp.so -> libgmp.so.10.4.1
< │   │   ├── libgmp.so.10 -> libgmp.so.10.4.1
< │   │   ├── libgmp.so.10.4.1
< │   │   ├── libgmpxx.so -> libgmpxx.so.4.6.1
< │   │   ├── libgmpxx.so.4 -> libgmpxx.so.4.6.1
< │   │   ├── libgmpxx.so.4.6.1
< │   │   ├── libgomp.so -> libgomp.so.1.0.0
< │   │   ├── libgomp.so.1 -> libgomp.so.1.0.0
< │   │   ├── libgomp.so.1.0.0
106d83
< │   │   ├── libLLVM-13jl.so
108,126c85,86
< │   │   ├── libLLVM.so -> libLLVM-13jl.so
< │   │   ├── libmbedcrypto.so -> libmbedcrypto.so.7
< │   │   ├── libmbedcrypto.so.2.28.0
< │   │   ├── libmbedcrypto.so.7 -> libmbedcrypto.so.2.28.0
< │   │   ├── libmbedtls.so -> libmbedtls.so.14
< │   │   ├── libmbedtls.so.14 -> libmbedtls.so.2.28.0
< │   │   ├── libmbedtls.so.2.28.0
< │   │   ├── libmbedx509.so -> libmbedx509.so.1
< │   │   ├── libmbedx509.so.1 -> libmbedx509.so.2.28.0
< │   │   ├── libmbedx509.so.2.28.0
< │   │   ├── libmpfr.so -> libmpfr.so.6.1.0
< │   │   ├── libmpfr.so.6 -> libmpfr.so.6.1.0
< │   │   ├── libmpfr.so.6.1.0
< │   │   ├── libnghttp2.so -> libnghttp2.so.14.22.0
< │   │   ├── libnghttp2.so.14 -> libnghttp2.so.14.22.0
< │   │   ├── libnghttp2.so.14.22.0
< │   │   ├── libopenblas64_.0.3.20.so
< │   │   ├── libopenblas64_.so -> libopenblas64_.0.3.20.so
< │   │   ├── libopenblas64_.so.0 -> libopenblas64_.0.3.20.so
---
> │   │   ├── libopenblas64_.so
> │   │   ├── libopenblas64_.so.0 -> libopenblas64_.so
130,135d89
< │   │   ├── libpcre2-8.so -> libpcre2-8.so.0.11.0
< │   │   ├── libpcre2-8.so.0 -> libpcre2-8.so.0.11.0
< │   │   ├── libpcre2-8.so.0.11.0
< │   │   ├── libquadmath.so -> libquadmath.so.0.0.0
< │   │   ├── libquadmath.so.0 -> libquadmath.so.0.0.0
< │   │   ├── libquadmath.so.0.0.0
142,150d95
< │   │   ├── libssh2.so -> libssh2.so.1
< │   │   ├── libssh2.so.1 -> libssh2.so.1.0.1
< │   │   ├── libssh2.so.1.0.1
< │   │   ├── libssp.so -> libssp.so.0.0.0
< │   │   ├── libssp.so.0 -> libssp.so.0.0.0
< │   │   ├── libssp.so.0.0.0
< │   │   ├── libstdc++.so -> libstdc++.so.6.0.29
< │   │   ├── libstdc++.so.6 -> libstdc++.so.6.0.29
< │   │   ├── libstdc++.so.6.0.29
157,159d101
< │   │   ├── libunwind.so -> libunwind.so.8.0.1
< │   │   ├── libunwind.so.8 -> libunwind.so.8.0.1
< │   │   ├── libunwind.so.8.0.1
163,165d104
< │   │   ├── libz.so -> libz.so.1
< │   │   ├── libz.so.1 -> libz.so.1.2.12
< │   │   ├── libz.so.1.2.12
171,172c110
< │   └── 7z
< ├── LICENSE.md
---
> │   └── 7z -> /nix/store/cnngxa3xfn55fbph8qmi42cgliwxbf7i-p7zip-17.04/bin/7z
553d490
<     │   ├── cert.pem
2443c2380
< 534 directories, 1906 files
---
> 534 directories, 1843 files
```
