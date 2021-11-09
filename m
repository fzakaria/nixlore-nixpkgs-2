From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terranix: use wrapProgram on terranix-doc-json
Date: Tue, 09 Nov 2021 18:44:05 +0000
Message-ID: <145231.c964431525@nixpkgs.nixlore.dev>
In-Reply-To: <145231@nixpkgs.nixlore.dev>
References: <145231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145231#issuecomment-964431525
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resulting wrapper:

```
$ cat ./result/bin/terranix-doc-json
#! /nix/store/phqa311klldrcbwid1i22dwnpfc9dnma-bash-5.1-p8/bin/bash -e
export PATH='/nix/store/22r0xq2brgk0xha0djg0s3sznhrpa5hf-jq-1.6-bin/bin:/nix/store/idx1xbwdhm37gbrk2nnqqi1x5q98hlxn-nix-2.3.16/bin'${PATH:+':'}$PATH
exec -a "$0" "/nix/store/ln5cbngny2fr4b24b947bd6wvhixp6rd-terranix-2.5.0/bin/.terranix-doc-json-wrapped"  "$@"
```
