From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pantheon.switchboard-plug-sharing: 2.1.4 -> 2.1.5
Date: Sun, 22 Aug 2021 09:06:27 +0000
Message-ID: <135170.c903237441@nixpkgs.nixlore.dev>
In-Reply-To: <135170@nixpkgs.nixlore.dev>
References: <135170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135170#issuecomment-903237441
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135170` at 46816417 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- pantheon.elementary-greeter
- pantheon.switchboard-plug-sharing
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-with-indicators

--------

Result of `nixpkgs-review pr 135170` at 46816417 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages skipped due to time constraints:

- pantheon.elementary-greeter
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-with-indicators

  1 package built successfully:

- pantheon.switchboard-plug-sharing

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/desktops/pantheon/apps/switchboard-plugs/sharing/default.nix:4:3:
```
  |
4 | , fetchpatch
  |   ^
```
