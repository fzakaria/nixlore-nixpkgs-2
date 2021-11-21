From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpscan 3.8.19 crashes at startup
Date: Sun, 21 Nov 2021 12:31:16 +0000
Message-ID: <146826.c974809059@nixpkgs.nixlore.dev>
In-Reply-To: <146826@nixpkgs.nixlore.dev>
References: <146826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146826#issuecomment-974809059
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> /nix/store/j68sj34yx1szr5hmblxvvyfs2vcyl3bi-bundler-2.2.24/lib/ruby/gems/2.7.0/gems/bundler-2.2.24/lib/bundler/spec_set.rb:90:in `block in materialize': Could not find nokogiri-1.12.4-x86_64-linux in any of the sources (Bundler::GemNotFound)

Not the first time, that `nokogiri` causes trouble. Adding `dependencies = ["mini_portile2" "racc"];` for `nokogiri` in `gemset.nix` could help.
