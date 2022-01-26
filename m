From: "psibi" <psibi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amber-secret: 0.1.1 -> 0.1.2
Date: Wed, 26 Jan 2022 13:17:50 +0000
Message-ID: <156369.r863523954@nixpkgs.nixlore.dev>
In-Reply-To: <156369@nixpkgs.nixlore.dev>
References: <156369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156369#pullrequestreview-863523954
X-GitHub-Login: psibi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested and seems to work fine:
```
❯ amber --version
amber 0.1.2 (Git SHA1 ac59cb6c45aca984f29a6163d797dfa9a6095adc)

~ via 🦀 v1.57.0
❯ amber --help
amber 0.1.2 (Git SHA1 ac59cb6c45aca984f29a6163d797dfa9a6095adc)
Utility to store encrypted secrets in version trackable plain text files

USAGE:
    amber [FLAGS] [OPTIONS] <SUBCOMMAND>

FLAGS:
    -h, --help        Prints help information
        --unmasked    Disable masking of secret values during exec
    -v, --verbose     Turn on verbose output
    -V, --version     Prints version information

OPTIONS:
        --amber-yaml <amber-yaml>    amber.yaml file location [env: AMBER_YAML=] [default:
                                     amber.yaml]

SUBCOMMANDS:
    encrypt     Add or update a secret
    exec        Run a command with all of the secrets set as environment variables
    generate    Generate a new strong secret value, and add it to the repository
    help        Prints this message or the help of the given subcommand(s)
    init        Initialize a new directory
    print       Print all of the secrets
    remove      Remove a secret
```

Reviewed-by: psibi <psibi@users.noreply.github.com>
