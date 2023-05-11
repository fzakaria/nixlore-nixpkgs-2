From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby_3_0: unpin openssl_1_1
Date: Thu, 11 May 2023 12:37:21 +0000
Message-ID: <229890.c1543921667@nixpkgs.nixlore.dev>
In-Reply-To: <229890@nixpkgs.nixlore.dev>
References: <229890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229890#issuecomment-1543921667
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And indeed `lib/ruby/3.0.0/openssl.rb` is present before this change.

https://hydra.nixos.org/build/219355113/nixlog/1:
```
*** Following extensions are not compiled:
openssl:
        Could not be configured. It will not be installed.
        /build/ruby-3.0.6/ext/openssl/extconf.rb:113: OpenSSL >= 1.0.1, < 3.0.0 or LibreSSL >= 2.5.0 is required
        Check ext/openssl/mkmf.log for more details.
*** Fix the problems, then remove these directories and try again if you want.
```
