From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazarr: 0.9.0.8 -> 0.9.2
Date: Fri, 12 Mar 2021 17:17:01 +0000
Message-ID: <115949.r610996943@nixpkgs.nixlore.dev>
In-Reply-To: <115949@nixpkgs.nixlore.dev>
References: <115949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115949#pullrequestreview-610996943
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

* [x] Diff LGTM
* [ ] Commits could be squashed together
* [x] Builds for me via ``nix-review`` on x86-64-linux
* [ ] Doesn't start when launched from command-line, see below

```
1 package built:
bazarr

warning: ignoring the user-specified setting 'experimental-features', because it is a restricted setting and you are not a trusted user
$ nix-shell ~/.cache/nixpkgs-review/pr-115949/shell.nix

[nix-shell:~/.cache/nixpkgs-review/pr-115949]$ bazarr 
Bazarr starting...
BAZARR The configuration directory doesn't exist and Bazarr cannot create it (permission issue?).
Bazarr exited.

[nix-shell:~/.cache/nixpkgs-review/pr-115949]$ bazarr --help
usage: bazarr.py [-h] [-c DIR] [-p PORT] [--no-update [BOOL]] [--debug [BOOL]] [--release-update [BOOL]] [--dev [BOOL]]
                 [--no-tasks [BOOL]]

optional arguments:
  -h, --help            show this help message and exit
  -c DIR, --config DIR  Directory containing the configuration (default: /nix/store/70j8vq1fy711idmvc6d0cccm7zysd2zs-
                        bazarr-0.9.2/src/data)
  -p PORT, --port PORT  Port number (default: 6767)
  --no-update [BOOL]    Disable update functionality (default: False)
  --debug [BOOL]        Enable console debugging (default: False)
  --release-update [BOOL]
                        Enable file based updater (default: False)
  --dev [BOOL]          Enable developer mode (default: False)
  --no-tasks [BOOL]     Disable all tasks (default: False)
```
