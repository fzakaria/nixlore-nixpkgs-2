From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bundler: 2.2.24 -> 2.3.6
Date: Fri, 28 Jan 2022 00:01:49 +0000
Message-ID: <156850.c1023751962@nixpkgs.nixlore.dev>
In-Reply-To: <156850@nixpkgs.nixlore.dev>
References: <156850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156850#issuecomment-1023751962
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macos 10.15:
```
builder for '/nix/store/qvq8p9xzs9b0913aam3qvxfm8790g33f-ruby2.7.5-metasploit-framework-6.1.25.drv' failed with exit code 1; last 10 log lines:
  hint: Names commonly chosen instead of 'master' are 'main', 'trunk' and
  hint: 'development'. The just-created branch can be renamed via this command:
  hint: 
  hint:      git branch -m <name>
  Initialized empty Git repository in /private/tmp/nix-build-ruby2.7.5-metasploit-framework-6.1.25.drv-0/metasploit-framework-4a1ba0f/.git/
  installing
  buildFlags:
  fatal: Needed a single revision
  Traceback (most recent call last):
  /nix/store/xpccsnlq8w8xnhmqsi8b9r37s995zyff-nix-bundle-install.rb:121:in `<main>': undefined method `with_build_args' for #<Bundler::RubygemsIntegration:0x00007fb525871338> (NoMethodError)
```
preventing build of `metasploit`
