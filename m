From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-appservice-irc: 0.38.0 -> 1.0.1
Date: Mon, 31 Jul 2023 11:05:15 +0000
Message-ID: <246188.c1658151402@nixpkgs.nixlore.dev>
In-Reply-To: <246188@nixpkgs.nixlore.dev>
References: <246188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246188#issuecomment-1658151402
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That was the same with the buildNpmPackage build.

```
/nix/store/dz5fsk46vdbydbrdp5x5gshkfkj1irbr-matrix-appservice-irc-0.38.0
❯ ./result/bin/matrix-appservice-irc --help
Usage:

Generating an application service registration file:
/nix/store/y85811fai07h16xqwh99wnql0cwgb17c-nodejs-18.16.1/bin/node -r [-f /path/to/save/registration.yaml] -u 'http://localhost:6789' -c CONFIG_FILE [-l my-app-service]

Running an application service with an existing registration file:
/nix/store/y85811fai07h16xqwh99wnql0cwgb17c-nodejs-18.16.1/bin/node -c CONFIG_FILE [-f /path/to/load/registration.yaml] [-p NUMBER]

Options:
  --help -h
      Display this help message
  --file -f
      The registration file to load or save to.
  --generate-registration -r
      Create a registration YAML file for this application service
  --url -u
      Registration Option. Required if -r is set. The URL where the application service is listening for HS requests
  --localpart -l
      Registration Option. Valid if -r is set. The user_id localpart to assign to the AS.
  --config -c
      The config file to load
  --port -p
      The port to listen on for HS requests
