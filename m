From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/grafana: refactor for RFC42
Date: Tue, 11 Oct 2022 23:27:30 +0000
Message-ID: <191768.c1275398556@nixpkgs.nixlore.dev>
In-Reply-To: <191768@nixpkgs.nixlore.dev>
References: <191768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191768#issuecomment-1275398556
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Grafana `settings` part is done, so I consider the PR ready for initial review.

Some things still left to do:
- <del>[ ] Add `services.grafana.path` analogous to other `path` options to provision Grafana config with a INI file (should we make the `path` thingie an RFC, actually?)</del>
- [x] The warning about plaintext passwords is removed for the time being while I'm figuring out how to use it with new syntax. It should also be modified to pop up at correct times (namely: when a password isn't specified with file)
- [x] Fix NixOS doc build
