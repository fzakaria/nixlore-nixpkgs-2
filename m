From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metasploit: 6.0.25 -> 6.0.26
Date: Wed, 20 Jan 2021 09:49:56 +0000
Message-ID: <110099.r572045148@nixpkgs.nixlore.dev>
In-Reply-To: <110099@nixpkgs.nixlore.dev>
References: <110099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110099#pullrequestreview-572045148
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
[nix-shell:~/.cache/nixpkgs-review/pr-110099]$ msfconsole
Following files may not be writable, so sudo is needed:
  /nix/store/w1ylpiswpxgvp67sfzb72ghbm0k0d3yy-metasploit-bundler-env/lib/ruby/gems/2.6.0
  /nix/store/w1ylpiswpxgvp67sfzb72ghbm0k0d3yy-metasploit-bundler-env/lib/ruby/gems/2.6.0/bin
  /nix/store/w1ylpiswpxgvp67sfzb72ghbm0k0d3yy-metasploit-bundler-env/lib/ruby/gems/2.6.0/bin
  /nix/store/w1ylpiswpxgvp67sfzb72ghbm0k0d3yy-metasploit-bundler-env/lib/ruby/gems/2.6.0/build_info
  /nix/store/w1ylpiswpxgvp67sfzb72ghbm0k0d3yy-metasploit-bundler-env/lib/ruby/gems/2.6.0/build_info/nokogiri-1.11.1.info
  /nix/store/w1ylpiswpxgvp67sfzb72ghbm0k0d3yy-metasploit-bundler-env/lib/ruby/gems/2.6.0/build_info/pg-1.2.3.info
  /nix/store/w1ylpiswpxgvp67sfzb72ghbm0k0d3yy-metasploit-bundler-env/lib/ruby/gems/2.6.0/build_info/sqlite3-1.4.2.info
  /nix/store/w1ylpiswpxgvp67sfzb72ghbm0k0d3yy-metasploit-bundler-env/lib/ruby/gems/2.6.0/bundler
  /nix/store/w1ylpiswpxgvp67sfzb72ghbm0k0d3yy-metasploit-bundler-env/lib/ruby/gems/2.6.0/cache
  /nix/store/w1ylpiswpxgvp67sfzb72ghbm0k0d3yy-metasploit-bundler-env/lib/ruby/gems/2.6.0/doc
  /nix/store/w1ylpiswpxgvp67sfzb72ghbm0k0d3yy-metasploit-bundler-env/lib/ruby/gems/2.6.0/extensions
  /nix/store/w1ylpiswpxgvp67sfzb72ghbm0k0d3yy-metasploit-bundler-env/lib/ruby/gems/2.6.0/gems
  /nix/store/w1ylpiswpxgvp67sfzb72ghbm0k0d3yy-metasploit-bundler-env/lib/ruby/gems/2.6.0/specifications
                                                  
# cowsay++
 ____________
< metasploit >
 ------------
       \   ,__,
        \  (oo)____
           (__)    )\
              ||--|| *


       =[ metasploit v6.0.26-dev                          ]
+ -- --=[ 2092 exploits - 1127 auxiliary - 355 post       ]
+ -- --=[ 592 payloads - 45 encoders - 10 nops            ]
+ -- --=[ 7 evasion                                       ]

Metasploit tip: Enable HTTP request and response logging 
with set HttpTrace true

msf6 > 
```
console comes up, shows some warnings. everything seem to be working fine though.

Reviewed-by: makefu <makefu@users.noreply.github.com>
