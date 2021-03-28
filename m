From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt5.qtwebengine: 5.15.2 -> 5.15.3
Date: Sun, 28 Mar 2021 07:19:58 +0000
Message-ID: <116724.c808858789@nixpkgs.nixlore.dev>
In-Reply-To: <116724@nixpkgs.nixlore.dev>
References: <116724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116724#issuecomment-808858789
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a [problem](https://hydra.nixos.org/build/140311701):
> Output limit exceeded

i.e. the produced size is over the 2 GiB limit we have on Hydra.
