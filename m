From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ardour: 6.9 -> 7.1
Date: Sun, 06 Nov 2022 18:45:04 +0000
Message-ID: <196290.c1304867100@nixpkgs.nixlore.dev>
In-Reply-To: <196290@nixpkgs.nixlore.dev>
References: <196290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196290#issuecomment-1304867100
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that I'm happy to include it -- but will need some guidance on writing the nix needed to do so :)

I just got it to install by replacing the ``install`` command by:
```
    mkdir -p "$out/share/media"
    cp -rp "${bundledContent}"/* "$out/share/media"
```

The media are in $out/share/media, but they do not show up in ardour yet.  :/
