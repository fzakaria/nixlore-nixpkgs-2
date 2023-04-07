From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: 2.2.19 -> 2.3.4
Date: Fri, 07 Apr 2023 19:08:29 +0000
Message-ID: <225136.c1500559386@nixpkgs.nixlore.dev>
In-Reply-To: <225136@nixpkgs.nixlore.dev>
References: <225136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225136#issuecomment-1500559386
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macos 10.15, ruby grpc fails to build:

```
rm -f /nix/store/b3b844qnab55034wmqjq2h62xa59sz1d-ruby2.7.8-grpc-1.53.0/lib/ruby/gems/2.7.0/gems/grpc-1.53.0/src/ruby/ext/grpc/libs/opt/libgrpc.a
ar -rv /nix/store/b3b844qnab55034wmqjq2h62xa59sz1d-ruby2.7.8-grpc-1.53.0/lib/ruby/gems/2.7.0/gems/grpc-1.53.0/src/ruby/ext/grpc/libs/opt/libgrpc.a /nix/store/b3b844qnab55034wmqjq2h62xa59sz1d-ruby2.7.8-grpc-1.53.0/lib/ruby/gems/2.7.0/gems/grpc-1.53.0/src/ruby/ext/grpc/objs/opt/src/core/ext/filters/backend_metrics/backend_metric_fi
make: ar: Argument list too long
make: *** [Makefile:1796: /nix/store/b3b844qnab55034wmqjq2h62xa59sz1d-ruby2.7.8-grpc-1.53.0/lib/ruby/gems/2.7.0/gems/grpc-1.53.0/src/ruby/ext/grpc/libs/opt/libgrpc.a] Error 127
make: Leaving directory '/nix/store/b3b844qnab55034wmqjq2h62xa59sz1d-ruby2.7.8-grpc-1.53.0/lib/ruby/gems/2.7.0/gems/grpc-1.53.0'
```
