From: "ConradMearns" <ConradMearns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: "Obsidian" knowledge management tool
Date: Thu, 25 Jun 2020 00:57:56 +0000
Message-ID: <89089.c649151165@nixpkgs.nixlore.dev>
In-Reply-To: <89089@nixpkgs.nixlore.dev>
References: <89089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89089#issuecomment-649151165
X-GitHub-Login: ConradMearns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
  profile = ''
    export LC_ALL=C.UTF-8
    export XDG_DATA_DIRS=${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}:${gtk3}/share/gsettings-schemas/${gtk3.name}:$XDG_DATA_DIRS
  '';
```

Is the incantation that fixed the issue for me
