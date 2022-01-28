From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bundler: 2.2.24 -> 2.3.6
Date: Fri, 28 Jan 2022 00:03:07 +0000
Message-ID: <156850.c1023752692@nixpkgs.nixlore.dev>
In-Reply-To: <156850@nixpkgs.nixlore.dev>
References: <156850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156850#issuecomment-1023752692
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macos 10.15:
```
builder for '/nix/store/xkpmir5bdf2kasx12jihskny5ff1vm9h-ruby2.7.5-vagrant-2.2.19.drv' failed with exit code 1; last 10 log lines:
  source root is vagrant-2.2.19
  setting SOURCE_DATE_EPOCH to timestamp 1636146944 of file vagrant-2.2.19/website/vercel.json
  patching sources
  configuring
  no configure script, doing nothing
  building
  installing
  buildFlags:
  Traceback (most recent call last):
  /nix/store/xpccsnlq8w8xnhmqsi8b9r37s995zyff-nix-bundle-install.rb:121:in `<main>': undefined method `with_build_args' for #<Bundler::RubygemsIntegration:0x00007fc39c8b2588> (NoMethodError)
```
preventing build of `vagrant`
