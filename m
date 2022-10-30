From: "liketechnik" <liketechnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `systemd.user.<unit-type>.<name>.wantedBy` suggests to use `multi-user.target`
Date: Sun, 30 Oct 2022 20:07:18 +0000
Message-ID: <143811.c1296340177@nixpkgs.nixlore.dev>
In-Reply-To: <143811@nixpkgs.nixlore.dev>
References: <143811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143811#issuecomment-1296340177
X-GitHub-Login: liketechnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the option is documented in [`nixos/lib/systemd-unit-options.nix`](https://github.com/NixOS/nixpkgs/blob/master/nixos/lib/systemd-unit-options.nix). The git log of that file points to #29453 as the last time the documentation was updated, which is the origin of that wording.

To me it sounds reasonable to update the wording to point to `default.target` or `graphical-session.target`. If I don't hear any complaints, I'll prepare a PR in the following days.
