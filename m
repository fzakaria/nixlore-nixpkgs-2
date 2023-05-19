From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubyPackages.openssl: build against OpenSSL 3
Date: Fri, 19 May 2023 22:49:02 +0000
Message-ID: <232906.c1555349756@nixpkgs.nixlore.dev>
In-Reply-To: <232906@nixpkgs.nixlore.dev>
References: <232906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232906#issuecomment-1555349756
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build rubyPackages_3_0.openssl
@ofborg build rubyPackages_3_1.openssl
@ofborg build rubyPackages_3_2.openssl

Fails when building GitLab, but generally builds.
```
ruby3.0.6-openssl>         --without-ssllib
ruby3.0.6-openssl> extconf.rb:113:in `<main>': OpenSSL >= 1.0.1, < 3.0.0 or LibreSSL >= 2.5.0 is required (RuntimeError)
ruby3.0.6-openssl> 
ruby3.0.6-openssl> To see why this extension failed to compile, please check the mkmf.log which can be found here:
ruby3.0.6-openssl> 
ruby3.0.6-openssl>   /nix/store/lpck7a5chp110ywk72k982hhvcca4vjp-ruby3.0.6-openssl-2.2.2/lib/ruby/gems/3.0.0/extensions/x86_64-linux/3.0.0/openssl-2.2.2/mkmf.log
ruby3.0.6-openssl> 
ruby3.0.6-openssl> extconf failed, exit code 1
