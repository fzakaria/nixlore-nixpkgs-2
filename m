From: "povik" <povik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yosys: fix build on darwin
Date: Tue, 09 Nov 2021 13:53:47 +0000
Message-ID: <145193.c964171753@nixpkgs.nixlore.dev>
In-Reply-To: <145193@nixpkgs.nixlore.dev>
References: <145193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145193#issuecomment-964171753
X-GitHub-Login: povik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 145193` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- glasgow (python39Packages.glasgow)
- python38Packages.glasgow

  9 packages built:

- mcy
- python38Packages.nmigen
- python38Packages.nmigen-boards
- python38Packages.nmigen-soc
- python39Packages.nmigen
- python39Packages.nmigen-boards
- python39Packages.nmigen-soc
- symbiyosys
- yosys
