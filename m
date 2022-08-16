From: "n0emis" <n0emis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbox: 3.2.7 -> 3.2.8
Date: Tue, 16 Aug 2022 13:32:01 +0000
Message-ID: <186677.c1216644047@nixpkgs.nixlore.dev>
In-Reply-To: <186677@nixpkgs.nixlore.dev>
References: <186677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186677#issuecomment-1216644047
X-GitHub-Login: n0emis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @n0emis @RaitoBezarius Is this command output intended?
>
> ```
> [nix-shell:~/.cache/nixpkgs-review/pr-186677]$ ./results/netbox/bin/netbox 
> 
> Type 'manage.py help <subcommand>' for help on a specific subcommand.
> 
> Available subcommands:
> 
> [django]
>     check
>     compilemessages
>     createcachetable
>     dbshell
>     diffsettings
>     dumpdata
>     flush
>     inspectdb
>     loaddata
>     makemessages
>     makemigrations
>     migrate
>     optimizemigration
>     runserver
>     sendtestemail
>     shell
>     showmigrations
>     sqlflush
>     sqlmigrate
>     sqlsequencereset
>     squashmigrations
>     startapp
>     startproject
>     test
>     testserver
> Note that only Django core commands are listed as settings are not properly configured (error: Specified configuration module (netbox.configuration) not found. Please define netbox/netbox/configuration.py per the documentation, or specify an alternate module in the NETBOX_CONFIGURATION environment variable.).
> ```
Yes, if you don't use the nixos-module, no configuration for netbox is present on the system. You'd have to deploy some yourself
