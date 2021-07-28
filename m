From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] convos: 6.24 -> 6.26
Date: Wed, 28 Jul 2021 22:13:07 +0000
Message-ID: <130833.c888655273@nixpkgs.nixlore.dev>
In-Reply-To: <130833@nixpkgs.nixlore.dev>
References: <130833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130833#issuecomment-888655273
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
machine # [   25.830304] convos[914]: CORE
machine # [   25.831255] convos[914]:   Crypt::Eksblowfish             0.009      (0.009)
machine # [   25.832764] convos[914]:   File::HomeDir                  1.006      (1.00)
machine # [   25.833831] convos[914]:   File::ReadBackwards            1.05       (1.05)
machine # [   25.837789] convos[914]:   HTTP::AcceptLanguage           0.02       (0.02)
machine # [   25.839904] convos[914]:   IO::Socket::SSL                2.068      (2.009)
machine # [   25.843322] convos[914]:   IRC::Utils                     0.12       (0.12)
machine # [   25.844404] convos[914]:   LinkEmbedder                   1.18       (1.20)
machine # [   25.847331] convos[914]:   Module::Install                1.19       (1.10)
machine # [   25.849305] convos[914]:   Mojolicious                    9.19       (9.14)
machine # [   25.852258] convos[914]:   Mojolicious::Plugin::OpenAPI   4.02       (4.02)
machine # [   25.854399] convos[914]:   Mojolicious::Plugin::Webpack   1.01       (1.01)
machine # [   25.856507] convos[914]:   Parse::IRC                     1.22       (1.22)
machine # [   25.858230] convos[914]:   Text::Markdown                 1.000031   (1.00)
machine # [   25.860558] convos[914]:   Time::Piece                    1.3401     (1.20)
machine # [   25.862232] convos[914]:   Unicode::UTF8                  0.62       (0.62)
machine # [   25.864364] convos[914]: OPTIONAL
machine # [   25.866195] convos[914]:   Cpanel::JSON::XS               4.25       (4.09)
machine # [   25.869024] convos[914]:   DBD::SQLite                    n/a        (1.66)     # Convos bot
machine # [   25.872121] convos[914]:   EV                             4.33       (4.0)
machine # [   25.874764] convos[914]:   Hailo                          n/a        (0.75)     # Convos bot
machine # [   25.877142] convos[914]:   IO::Socket::Socks              n/a        (0.64)
machine # [   25.879383] convos[914]:   Math::Calc::Parser             n/a        (1.00)     # Convos bot
machine # [   25.881726] convos[914]:   Net::LDAP                      n/a        (0.68)     # LDAP user management
machine # [   25.884061] convos[914]: DEVELOP
machine # [   25.886091] convos[914]:   Test::Deep                     1.130      (0.11)
machine # [   25.888001] convos[914]:   Test::More                     1.302183   (0.88)
machine # [   25.892958] convos[907]: It is not possible to start Convos at this point, since there
machine # [   25.900846] convos[907]: are some missing dependencies that need to be installed.
machine # [   25.902032] convos[907]: Run "/nix/store/zzz8b83390h5vvlvpj3n3x4pblw5wjfi-perl5.34.0-convos-6.26/bin/.convos-wrapped install" to install the missing dependencies above.
machine # [   25.935506] systemd[1]: convos.service: Main process exited, code=exited, status=1/FAILURE
machine # [   25.938573] systemd[1]: convos.service: Failed with result 'exit-code'.
machine # [   25.944055] systemd[1]: convos.service: Consumed 2.613s CPU time, no IP traffic.
```

Can you look into the failing test?
