From: "gdamjan" <gdamjan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-appservice-irc: 0.38.0 -> 1.0.1
Date: Sun, 30 Jul 2023 21:37:53 +0000
Message-ID: <246188.c1657272149@nixpkgs.nixlore.dev>
In-Reply-To: <246188@nixpkgs.nixlore.dev>
References: <246188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246188#issuecomment-1657272149
X-GitHub-Login: gdamjan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a way to make some smart enough wrapper to replace the [`bin`](https://github.com/matrix-org/matrix-appservice-irc/blob/develop/bin/matrix-appservice-irc) script that comes with matrix-appservice-irc so that it doesn't say it's running `node`?

```
# ./result/bin/matrix-appservice-irc 
Usage:

Generating an application service registration file:
/nix/store/5vm8fh4q21xlk7i1y6rqykqar296dglr-nodejs-slim-18.16.1/bin/node -r [-f /path/to/save/registration.yaml] -u 'http://localhost:6789' -c CONFIG_FILE [-l my-app-service]

Running an application service with an existing registration file:
/nix/store/5vm8fh4q21xlk7i1y6rqykqar296dglr-nodejs-slim-18.16.1/bin/node -c CONFIG_FILE [-f /path/to/load/registration.yaml] [-p NUMBER]
```
