From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] discourse: 2.6.5 -> 2.7.0
Date: Fri, 28 May 2021 18:31:27 +0000
Message-ID: <124505.c850595179@nixpkgs.nixlore.dev>
In-Reply-To: <124505@nixpkgs.nixlore.dev>
References: <124505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124505#issuecomment-850595179
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like aarch64 is broken from ruby packages: 
```
LoadError: Could not open library '/nix/store/hbnd096d0yhgsxgv142xm3agn56j1vh5-ruby2.7.3-mini_suffix-0.3.2/lib/ruby/gems/2.7.0/gems/mini_suffix-0.3.2/vendor/libpsl.x86_64.so': /nix/store/hbnd096d0yhgsxgv142xm3agn56j1vh5-ruby2.7.3-mini_suffix-0.3.2/lib/ruby/gems/2.7.0/gems/mini_suffix-0.3.2/vendor/libpsl.x86_64.so: cannot open shared object file: No such file or directory.
```
Do you mind removing it as a platform?
