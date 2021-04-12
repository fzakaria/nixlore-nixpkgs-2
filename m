From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [20.09] element: 1.7.24 -> 1.7.25
Date: Mon, 12 Apr 2021 20:01:05 +0000
Message-ID: <119241.r633917430@nixpkgs.nixlore.dev>
In-Reply-To: <119241@nixpkgs.nixlore.dev>
References: <119241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119241#pullrequestreview-633917430
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

* [x] Diff LGTM
* [x] Commits LGTM
* [x] Builds via ``nix-review`` on x86-64-linux:

```
1 package built:
element-desktop

[nix-shell:~/.cache/nixpkgs-review/pr-119241]$ element-desktop --help
Keytar isn't installed; secure key storage is disabled.
Seshat isn't installed, event indexing is disabled.
Options:
  --profile-dir {path}: Path to where to store the profile.
  --profile {name}:     Name of alternate profile to use, allows for running multiple accounts.
  --devtools:           Install and use react-devtools and react-perf.
  --no-update:          Disable automatic updating.
  --hidden:             Start the application hidden in the system tray.
  --help:               Displays this help message.
And more such as --proxy, see:https://electronjs.org/docs/api/command-line-switches
```

Reviewed-by: drewrisinger <drewrisinger@users.noreply.github.com>
