From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpra: 4.3.3 -> 4.4.3
Date: Sat, 04 Mar 2023 11:19:08 +0000
Message-ID: <219371.c1454705043@nixpkgs.nixlore.dev>
In-Reply-To: <219371@nixpkgs.nixlore.dev>
References: <219371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219371#issuecomment-1454705043
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1 package failed to build:
> ib-controller

[ib-controller](https://github.com/NixOS/nixpkgs/blob/7705b76cc1936920bccdedc0405b8a7dab641c08/pkgs/applications/office/ib/controller/default.nix) depends on [ib-tws](https://github.com/NixOS/nixpkgs/blob/7705b76cc1936920bccdedc0405b8a7dab641c08/pkgs/applications/office/ib/tws/default.nix) which is unfree and requires a pre-downloaded file, so I'm guessing that's why it fails to build?
