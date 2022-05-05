From: "anthr76" <anthr76@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kalendar: Icon theme "breeze" not found.
Date: Thu, 05 May 2022 13:05:08 +0000
Message-ID: <170352.c1118524161@nixpkgs.nixlore.dev>
In-Reply-To: <170352@nixpkgs.nixlore.dev>
References: <170352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170352#issuecomment-1118524161
X-GitHub-Login: anthr76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```

~~> /nix/store/z29x8c3a9q3vnh39r9m9jyi96jxsph0d-akonadi-22.04.0/bin/akonadictl status                                  breeze-icons kalendar
Akonadi Control: stopped
Akonadi Server: stopped
Akonadi Server Search Support: available (Remote Search)
Available Agent Types: akonadi_knut_resource

anthonyjrabbito@rs2

->>                                                                                                                    breeze-icons kalendar

anthonyjrabbito@rs2

->> /nix/store/z29x8c3a9q3vnh39r9m9jyi96jxsph0d-akonadi-22.04.0/bin/akonadictl start                                   breeze-icons kalendar
org.kde.pim.akonadictl: Starting Akonadi Server...
Error: unable to execute binary akonadi_control

anthonyjrabbito@rs2

~~> /nix/store/z29x8c3a9q3vnh39r9m9jyi96jxsph0d-akonadi-22.04.0/bin/akonadi_control --help                             breeze-icons kalendar
Usage: /nix/store/z29x8c3a9q3vnh39r9m9jyi96jxsph0d-akonadi-22.04.0/bin/akonadi_control [options]
Akonadi Control Process
Do not run this manually, use 'akonadictl' instead to start/stop Akonadi.

Options:
  -h, --help         Displays help on commandline options.
  --help-all         Displays help including Qt specific options.
  -v, --version      Displays version information.
  --instance <name>  Namespace for starting multiple Akonadi instances in the
                     same user session
  --verbose          Make Akonadi very chatty
  ```
