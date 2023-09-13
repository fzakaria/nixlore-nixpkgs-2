From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby-modules: Allow the user to specify files the Gemfile depends on
Date: Wed, 13 Sep 2023 04:46:44 +0000
Message-ID: <254658.c1716938155@nixpkgs.nixlore.dev>
In-Reply-To: <254658@nixpkgs.nixlore.dev>
References: <254658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254658#issuecomment-1716938155
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> head $(which rackup) | grep 'BUNDLE_GEMFILE'

```
ls -a /nix/store/alr8rwbpqvkb762apaw2vxhq5qki8qpn-gemfile-and-lockfile/
.  ..  Gemfile  Gemfile.lock  .ruby-version
```
