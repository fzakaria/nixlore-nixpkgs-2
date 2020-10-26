From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] metasploit: update to 6.0.12, add updateScript
Date: Mon, 26 Oct 2020 00:03:04 +0000
Message-ID: <101687.c716235444@nixpkgs.nixlore.dev>
In-Reply-To: <101687@nixpkgs.nixlore.dev>
References: <101687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101687#issuecomment-716235444
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

when starting I get
results/metasploit/bin/msfconsole
Following files may not be writable, so sudo is needed:
  /nix/store/g57ln13r4y0z374im449lh56wzylzkqz-metasploit-bundler-env/lib/ruby/gems/2.6.0
  /nix/store/g57ln13r4y0z374im449lh56wzylzkqz-metasploit-bundler-env/lib/ruby/gems/2.6.0/bin
  /nix/store/g57ln13r4y0z374im449lh56wzylzkqz-metasploit-bundler-env/lib/ruby/gems/2.6.0/bin
  /nix/store/g57ln13r4y0z374im449lh56wzylzkqz-metasploit-bundler-env/lib/ruby/gems/2.6.0/build_info
  /nix/store/g57ln13r4y0z374im449lh56wzylzkqz-metasploit-bundler-env/lib/ruby/gems/2.6.0/build_info/nokogiri-1.10.10.info
  /nix/store/g57ln13r4y0z374im449lh56wzylzkqz-metasploit-bundler-env/lib/ruby/gems/2.6.0/build_info/pg-1.2.3.info
  /nix/store/g57ln13r4y0z374im449lh56wzylzkqz-metasploit-bundler-env/lib/ruby/gems/2.6.0/build_info/sqlite3-1.4.2.info
  /nix/store/g57ln13r4y0z374im449lh56wzylzkqz-metasploit-bundler-env/lib/ruby/gems/2.6.0/bundler
  /nix/store/g57ln13r4y0z374im449lh56wzylzkqz-metasploit-bundler-env/lib/ruby/gems/2.6.0/cache
  /nix/store/g57ln13r4y0z374im449lh56wzylzkqz-metasploit-bundler-env/lib/ruby/gems/2.6.0/doc
  /nix/store/g57ln13r4y0z374im449lh56wzylzkqz-metasploit-bundler-env/lib/ruby/gems/2.6.0/extensions
  /nix/store/g57ln13r4y0z374im449lh56wzylzkqz-metasploit-bundler-env/lib/ruby/gems/2.6.0/gems
  /nix/store/g57ln13r4y0z374im449lh56wzylzkqz-metasploit-bundler-env/lib/ruby/gems/2.6.0/specifications

not critical but is it possible to hide those ?
