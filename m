From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxkbcommon: 0.10.0 -> 1.0.3
Date: Thu, 31 Dec 2020 01:12:39 +0000
Message-ID: <108004.c752808218@nixpkgs.nixlore.dev>
In-Reply-To: <108004@nixpkgs.nixlore.dev>
References: <108004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108004#issuecomment-752808218
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the [NEWS](https://github.com/xkbcommon/libxkbcommon/blob/xkbcommon-1.0.3/NEWS), the following items caught my attention:

- “Add libxkbregistry as configure-time optional library.” Is this included in the package? Can it be built separately?
- “Add /etc/xkb as extra lookup path for system data files.” Does this load from `/etc` or `${libxkbcommon}/etc`? In the latter case, a patch like https://github.com/NixOS/nixpkgs/blob/9206c0d115c2e13767e7b770b903eda9856f78ee/pkgs/os-specific/linux/firmware/fwupd/add-option-for-installation-sysconfdir.patch might be necessary to have it working properly.
- “Add an `xkbcli` command-line utility.” Does the utility work without changes or is some wrapping required?
- “The tests no longer rely on bash, only Python” Is it possible that this fixes the tests?
