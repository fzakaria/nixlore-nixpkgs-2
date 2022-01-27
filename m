From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bundler: 2.2.24 -> 2.3.6
Date: Thu, 27 Jan 2022 23:38:56 +0000
Message-ID: <156850.c1023741624@nixpkgs.nixlore.dev>
In-Reply-To: <156850@nixpkgs.nixlore.dev>
References: <156850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156850#issuecomment-1023741624
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macos 10.15:
```
builder for '/nix/store/d2n3qffxd5niadqwbkv1ab1l2908pa3d-ruby2.7.5-language_detector-0.1.2.drv' failed with exit code 1; last 10 log lines:
  hint: 
  hint: Names commonly chosen instead of 'master' are 'main', 'trunk' and
  hint: 'development'. The just-created branch can be renamed via this command:
  hint: 
  hint:         git branch -m <name>
  Initialized empty Git repository in /private/tmp/nix-build-ruby2.7.5-language_detector-0.1.2.drv-0/language_detector-8910279/.git/
  installing
  buildFlags:
  Traceback (most recent call last):
  /nix/store/xpccsnlq8w8xnhmqsi8b9r37s995zyff-nix-bundle-install.rb:121:in `<main>': undefined method `with_build_args' for #<Bundler::RubygemsIntegration:0x00007fcbac181288> (NoMethodError)
```
preventing build of `anystyle-cli`
