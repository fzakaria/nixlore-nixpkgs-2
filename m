From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opentabletdriver package crashes due to missing GSettings schema path
Date: Tue, 02 Aug 2022 08:49:32 +0000
Message-ID: <184652.c1202201804@nixpkgs.nixlore.dev>
In-Reply-To: <184652@nixpkgs.nixlore.dev>
References: <184652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184652#issuecomment-1202201804
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm pretty new to nix, so I don't know if maybe I'm missing some configuration? :)

Yeah, I think you're missing some configuration, because it works fine for me (I am using the module, `hardware.opentabletdriver`:

![2022-08-02_09-45-29-screenshot](https://user-images.githubusercontent.com/844343/182332914-03b45ccc-0a7b-4ab9-8432-4648ec95edf0.png)

CC @jtojnar, maybe he knows the reason and if we should add the `--prefix XDG_DATA_DIRS: "$GSETTINGS_SCHEMAS_PATH"` or not.
