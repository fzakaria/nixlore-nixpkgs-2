From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libbpf: 0.6.1 -> 0.7.0, bcc 0.23.0 -> 0.24.0
Date: Thu, 17 Feb 2022 14:06:03 +0000
Message-ID: <159173.c1042985069@nixpkgs.nixlore.dev>
In-Reply-To: <159173@nixpkgs.nixlore.dev>
References: <159173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159173#issuecomment-1042985069
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the libbpf 0.7.0 release tag has been changed on `11. Feb. 2022, 22:01 MEZ` (libbpf/libbpf@2cd2d03f63242c048a896179398c68d2dbefe3d6), after this PR has been opened/tested :facepalm:

```log
error: hash mismatch in fixed-output derivation '/nix/store/4n582hdmix1rlndn0pxa9ryvd85308zq-source.drv':
         specified: sha256-ieJ19igGCoPKGX6J0mQG+QD7QcXHX2SVzZUjMwxum/M=
            got:    sha256-NFVJ8JquWVzu+QoaaOMzhnu6/IqdP1FPhtJFidXA4L4=
error: 1 dependencies of derivation '/nix/store/iaf2mkwg5qj7qd7saymvndmlhghws9fi-libbpf-0.7.0.drv' failed to build
```
