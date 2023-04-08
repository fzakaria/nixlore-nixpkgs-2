From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] infisical: init at 0.3.7
Date: Sat, 08 Apr 2023 06:14:04 +0000
Message-ID: <225258.r1376724811@nixpkgs.nixlore.dev>
In-Reply-To: <225258@nixpkgs.nixlore.dev>
References: <225258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225258#pullrequestreview-1376724811
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Using nixpkgs-review:

1 package built:
infisical

```
[nix-shell:~/.cache/nixpkgs-review/pr-225258]$ infisical 
Infisical is a simple, end-to-end encrypted service that enables teams to sync and manage their environment variables across their development life cycle.

Usage:
  infisical [command]

Available Commands:
  export      Used to export environment variables to a file
  help        Help about any command
  init        Used to initialize your project with Infisical
  login       Login into your Infisical account
  reset       Used delete all Infisical related data on your machine
  run         Used to inject environments variables into your application process
  secrets     Used to create, read update and delete secrets
  vault       Used to manage where your Infisical login token is saved on your machine

Flags:
  -d, --debug           Enable verbose logging
      --domain string   Point the CLI to your own backend [can also set via environment variable name: INFISICAL_API_URL] (default "https://app.infisical.com/api")
  -h, --help            help for infisical
  -t, --toggle          Help message for toggle
  -v, --version         version for infisical

Use "infisical [command] --help" for more information about a command.
```

Builds and basic cli invocation works.

Thanks for the contribution! UwU

Reviewed-by: fabianhjr <fabianhjr@users.noreply.github.com>
