From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python39Packages.ruamel: adopt
Date: Wed, 03 Nov 2021 09:50:04 +0000
Message-ID: <144160.c958792455@nixpkgs.nixlore.dev>
In-Reply-To: <144160@nixpkgs.nixlore.dev>
References: <144160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144160#issuecomment-958792455
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some `ruamel_yaml` occurrences remained.  That now causes a problem, as some places are strict in not allowing aliases, e.g. it would become a channel blocker: https://hydra.nixos.org/build/157517452
