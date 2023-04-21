From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use more lib.optionalString
Date: Fri, 21 Apr 2023 11:15:05 +0000
Message-ID: <222080.c1517670998@nixpkgs.nixlore.dev>
In-Reply-To: <222080@nixpkgs.nixlore.dev>
References: <222080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222080#issuecomment-1517670998
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This merge broke `nixosTests.acme` and is blocking `nixos-unstable*` channels.  Example failure: https://hydra.nixos.org/build/216933430
