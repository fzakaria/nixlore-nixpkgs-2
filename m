From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octavePackages.netcdf: 1.0.17 -> 1.0.18
Date: Thu, 12 Oct 2023 20:53:43 +0000
Message-ID: <260574.r1675181414@nixpkgs.nixlore.dev>
In-Reply-To: <260574@nixpkgs.nixlore.dev>
References: <260574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260574#pullrequestreview-1675181414
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```
Incompatible version or missing dependency?
libnetcdf.so.19: cannot open shared object file: No such file or directory
error: called from
    doc_cache_create>create_cache at line 116 column 20
    gen_doc_cache_in_dir>@<anonymous> at line 150 column 20
    doc_cache_create>gen_doc_cache_in_dir at line 151 column 9
    doc_cache_create at line 62 column 12
    install>generate_lookfor_cache at line 840 column 5
    install at line 241 column 7
    pkg at line 619 column 9
error: ignoring const execution_exception& while preparing to exit
error: builder for '/nix/store/q7k02idgraflghp4nmnil14skh6ivcr9-octave-8.3.0-env.drv' failed with exit code 1;
       last 10 log lines:
       > libnetcdf.so.19: cannot open shared object file: No such file or directory
       > error: called from
       >     doc_cache_create>create_cache at line 116 column 20
       >     gen_doc_cache_in_dir>@<anonymous> at line 150 column 20
       >     doc_cache_create>gen_doc_cache_in_dir at line 151 column 9
       >     doc_cache_create at line 62 column 12
       >     install>generate_lookfor_cache at line 840 column 5
       >     install at line 241 column 7
       >     pkg at line 619 column 9
       > error: ignoring const execution_exception& while preparing to exit
       For full logs, run 'nix log /nix/store/q7k02idgraflghp4nmnil14skh6ivcr9-octave-8.3.0-env.drv'.
```
