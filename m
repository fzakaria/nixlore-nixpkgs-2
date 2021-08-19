From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-caller: 2.3.0 -> 2.3.1
Date: Thu, 19 Aug 2021 01:14:44 +0000
Message-ID: <134458.r733470665@nixpkgs.nixlore.dev>
In-Reply-To: <134458@nixpkgs.nixlore.dev>
References: <134458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134458#pullrequestreview-733470665
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Change looks good

Builds, starts

```
[nix-shell:~/.cache/nixpkgs-review/pr-134458]$ ./results/proton-caller/bin/proton-call
error: cannot open config file

[nix-shell:~/.cache/nixpkgs-review/pr-134458]$ ./results/proton-caller/bin/proton-call --help
Usage: proton-call [OPTIONS]... EXE [EXTRA]...

Options:
    -c, --custom [PATH]     Path to a directory containing Proton to use
    -h, --help              View this help message
    -l, --log               Pass PROTON_LOG variable to Proton
    -p, --proton [VERSION]  Use Proton VERSION from `common`
    -r, --run EXE           Run EXE in proton
    -v, --verbose           Run in verbose mode
    -V, --version           View version information

Config:
    The config file should be located at '$XDG_CONFIG_HOME/proton.conf' or '$HOME/.config/proton.conf'

    The config requires two values.
    Data: a location to any directory to contain Proton's runtime files.
    Common: the directory where your proton versions are stored, usually Steams' common directory.

    Example:
        data = "/home/avery/Documents/Proton/env/"
        common = "/home/avery/.steam/steam/steamapps/common/"
```

Reviewed-by: davidak <davidak@users.noreply.github.com>
