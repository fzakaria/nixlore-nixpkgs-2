From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] convos: 6.42 -> 7.02
Date: Wed, 03 Aug 2022 07:33:16 +0000
Message-ID: <176640.c1203591584@nixpkgs.nixlore.dev>
In-Reply-To: <176640@nixpkgs.nixlore.dev>
References: <176640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176640#issuecomment-1203591584
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 176640` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  23 packages built:

- convos
- perl532Packages.Future
- perl532Packages.FutureAsyncAwait
- perl532Packages.IOAsync
- perl532Packages.IOAsyncSSL
- perl532Packages.NetAsyncHTTP
- perl532Packages.NetAsyncPing
- perl532Packages.NetAsyncWebSocket
- perl532Packages.PLS
- perl532Packages.SyntaxKeywordTry
- perl532Packages.XSParseKeyword
- perl532Packages.XSParseSublike
- perl534Packages.Future
- perl534Packages.FutureAsyncAwait
- perl534Packages.IOAsync
- perl534Packages.IOAsyncSSL
- perl534Packages.NetAsyncHTTP
- perl534Packages.NetAsyncPing
- perl534Packages.NetAsyncWebSocket
- perl534Packages.PLS
- perl534Packages.SyntaxKeywordTry
- perl534Packages.XSParseKeyword
- perl534Packages.XSParseSublike

`convos version`:
```
CORE
  Name                           Installed  Required  
  Crypt::Passphrase              0.003      0.003     
  Crypt::Passphrase::Argon2      0.003      0.003     
  Crypt::Passphrase::Bcrypt      0.001      0.001     
  File::HomeDir                  1.006      1.00      
  File::ReadBackwards            1.05       1.05      
  Future::AsyncAwait             0.58       0.56      
  HTTP::AcceptLanguage           0.02       0.02      
  IO::Socket::SSL                2.068      2.009     
  IRC::Utils                     0.12       0.12      
  LinkEmbedder                   1.20       1.20      
  Module::Install                1.19       1.10      
  Mojolicious                    9.26       9.20      
  Mojolicious::Plugin::OpenAPI   5.05       4.02      
  Mojolicious::Plugin::Syslog    0.06       0.06      
  Mojolicious::Plugin::Webpack   1.01       1.01      
  Parse::IRC                     1.22       1.22      
  Syntax::Keyword::Try           0.27       0.27      
  Text::Markdown::Hoedown        1.03       1.03      
  Time::Piece                    1.3401     1.20      
  Unicode::UTF8                  0.62       0.62      
  perl                           5.034001   5.020     

OPTIONAL
  Name                           Installed  Required  
  Cpanel::JSON::XS               4.25       4.09      
  DBD::SQLite                    n/a        1.66      For Convos bot
  EV                             4.33       4.0       
  Hailo                          n/a        0.75      For Convos bot
  IO::Socket::Socks              n/a        0.64      Not installed.
  Math::Calc::Parser             n/a        1.00      For Convos bot
  Net::LDAP                      n/a        0.68      For LDAP user management

DEVELOP
  Name                           Installed  Required  
  Test::Deep                     1.130      0.11      
  Test::More                     1.302183   0.88      
```
