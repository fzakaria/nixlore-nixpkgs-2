From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icingaweb2: 2.11.1 -> 2.11.3
Date: Wed, 24 Aug 2022 09:43:39 +0000
Message-ID: <183358.c1225483777@nixpkgs.nixlore.dev>
In-Reply-To: <183358@nixpkgs.nixlore.dev>
References: <183358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183358#issuecomment-1225483777
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dasJ At least the binary included in this web package is broken
```
[nix-shell:~/.cache/nixpkgs-review/pr-183358]$ ./results/icingaweb2/bin/icingacli 

Fatal error: Uncaught Error: Class "ipl\I18n\GettextTranslator" not found in /nix/store/862v81lbyjh0b5v4sczjvzyxph746zdw-icingaweb2-2.11.1/library/Icinga/Application/ApplicationBootstrap.php:699
Stack trace:
#0 /nix/store/862v81lbyjh0b5v4sczjvzyxph746zdw-icingaweb2-2.11.1/library/Icinga/Application/Cli.php(44): Icinga\Application\ApplicationBootstrap->prepareInternationalization()
#1 /nix/store/862v81lbyjh0b5v4sczjvzyxph746zdw-icingaweb2-2.11.1/library/Icinga/Application/ApplicationBootstrap.php(416): Icinga\Application\Cli->bootstrap()
#2 /nix/store/862v81lbyjh0b5v4sczjvzyxph746zdw-icingaweb2-2.11.1/bin/.icingacli-wrapped(7): Icinga\Application\ApplicationBootstrap::start()
#3 {main}
  thrown in /nix/store/862v81lbyjh0b5v4sczjvzyxph746zdw-icingaweb2-2.11.1/library/Icinga/Application/ApplicationBootstrap.php on line 699
```
