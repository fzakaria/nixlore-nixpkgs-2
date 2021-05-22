From: "jgarte" <jgarte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Disable Telemetry in fsharp: DOTNET_CLI_TELEMETRY_OPTOUT=1
Date: Sat, 22 May 2021 20:58:26 +0000
Message-ID: <124067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124067
X-GitHub-Login: jgarte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, the current fsharp package has telemetry enabled:

https://github.com/NixOS/nixpkgs/blob/nixos-20.09/pkgs/development/compilers/fsharp/default.nix#L42

In order to disable it, the following flag must be configured:

`DOTNET_CLI_TELEMETRY_OPTOUT=1`

Could this environment variable be turned on by default in the nix package definition itself?

If I submit a pull request for with this flag turned on would it be accepted?

# References

https://youtu.be/9GOdn1QY2d4?t=825

Alternate invidious link for above video (@13:46):

https://invidious.kavin.rocks/watch?v=9GOdn1QY2d4

https://github.com/actions/setup-dotnet/pull/92/commits/fe5534da3839f380da360b8b95ad3d3c1c6c02e1

https://www.michaelcrump.net/part12-aspnetcore/

https://stackoverflow.com/questions/39306618/how-do-i-set-the-value-in-a-command-shell-for-dotnet-core

> You can also turn it off on MacOS and Linux by running the `export DOTNET_CLI_TELEMETRY_OPTOUT=1` from the shell.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/124067
