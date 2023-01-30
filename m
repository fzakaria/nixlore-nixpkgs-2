From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: groff date and time registers show to 1980-1-1 1:0:0 when using nix develop
Date: Mon, 30 Jan 2023 18:07:30 +0000
Message-ID: <212239.c1409083407@nixpkgs.nixlore.dev>
In-Reply-To: <212239@nixpkgs.nixlore.dev>
References: <212239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212239#issuecomment-1409083407
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, @symphorien, that works very well :pray:

FWIW: The [Nixpkgs Manual](https://nixos.org/manual/nixpkgs/stable) suggests something along the lines below—which does not work verbatim for me yet `shellHook` does.

```
  postShellHook = ''
    # […]
    unset SOURCE_DATE_EPOCH
  '';
````
