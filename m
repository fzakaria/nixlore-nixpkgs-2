From: "psydvl" <psydvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bottles: 2022.5.28-trento-3 -> 2022.7.28-brescia-2
Date: Sun, 17 Jul 2022 09:28:52 +0000
Message-ID: <181819.c1186458416@nixpkgs.nixlore.dev>
In-Reply-To: <181819@nixpkgs.nixlore.dev>
References: <181819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181819#issuecomment-1186458416
X-GitHub-Login: psydvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no need to update `libadwaita` on alpha
Package don't expect latest version, even in https://github.com/bottlesdevs/Bottles/blob/2022.7.14-brescia-3/.github/workflows/build_pkgs_release.yml listed [libadwaita-dev](https://packages.ubuntu.com/jammy/libadwaita-1-dev) which in Ubuntu is based on libadwaita 1.1.0
