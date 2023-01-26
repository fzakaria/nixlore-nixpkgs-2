From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fwupd: fix config parameter name
Date: Thu, 26 Jan 2023 11:41:22 +0000
Message-ID: <212440.r1270909544@nixpkgs.nixlore.dev>
In-Reply-To: <212440@nixpkgs.nixlore.dev>
References: <212440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212440#pullrequestreview-1270909544
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This is also required to be able to update to version 1.8.10, as otherwise fwupd tries to migrate the setting automatically and throws an error because `/etc/fwupd/` is not writable

Reviewed-by: r-vdp <r-vdp@users.noreply.github.com>
