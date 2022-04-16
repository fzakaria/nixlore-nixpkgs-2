From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] driftctl: 0.28.0 -> 0.28.1
Date: Sat, 16 Apr 2022 17:36:45 +0000
Message-ID: <168922.c1100715952@nixpkgs.nixlore.dev>
In-Reply-To: <168922@nixpkgs.nixlore.dev>
References: <168922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168922#issuecomment-1100715952
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Reviewed points

- [X] package name fits guidelines
- [X] package version fits guidelines
- [X] package build on x86_64-linux
- [X] executables tested on x86_64-linux
- [X] all depending packages build
```
Detect, track and alert on infrastructure drift.

Usage: driftctl <command> [flags]

COMMANDS:
  completion               Generate completion script
  gen-driftignore          Generate a .driftignore file based on your scan result
  scan                     Scan
  version                  Display driftctl version

FLAGS:
  -h, --help                Display help for command
      --send-crash-report   Enable error reporting. Crash data will be sent to us via Sentry.
                            WARNING: may leak sensitive data (please read the documentation for more details)
                            This flag should be used only if an error occurs during execution

LEARN MORE:
  Use "driftctl <command> --help" for more information about a command
```
