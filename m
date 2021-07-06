From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] avro-cpp: 1.8.2 -> 1.10.2
Date: Tue, 06 Jul 2021 12:32:32 +0000
Message-ID: <129416.c874719235@nixpkgs.nixlore.dev>
In-Reply-To: <129416@nixpkgs.nixlore.dev>
References: <129416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129416#issuecomment-874719235
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129416` at 788a4c2c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- irods <https://gist.github.com/498fd7a2dc3cf23ff6a0e735d4011301>
- irods-icommands <https://gist.github.com/8867dfd20ba0ae16dce23454ba443cff>
- kafkacat <https://gist.github.com/d95be53a699e988f416e0197323b278f>
- libserdes <https://gist.github.com/b4ed72b44287cee5148fa524bcf75e99>

  1 package built successfully:

- avro-cpp

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 129416` at 788a4c2c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- irods <https://gist.github.com/a229eb8c0c98187769ee3ac62f80f9d4>
- irods-icommands <https://gist.github.com/76a02eef88ddb3432109ab5c10827bdf>
- kafkacat <https://gist.github.com/572c401c7c0b455623f0174ce2fdf0ae>
- libserdes <https://gist.github.com/982136f301089c001afb09771ee566d7>

  1 package built successfully:

- avro-cpp

  2 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'BOOST_MESSAGE' doesn't match anything in file 'test/buffertest.cc'
Near pkgs/development/libraries/avro-c++/default.nix:21:0:
```
   |
21 |     description = "A C++ library which implements parts of the Avro Specification";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'BOOST_CHECKPOINT' doesn't match anything in file 'test/SchemaTests.cc'
Near pkgs/development/libraries/avro-c++/default.nix:21:0:
```
   |
21 |     description = "A C++ library which implements parts of the Avro Specification";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
