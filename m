From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tor-browser-bundle-bin: Some website tabs crash reproducibly
Date: Mon, 17 Aug 2020 12:29:32 +0000
Message-ID: <95665.c674852376@nixpkgs.nixlore.dev>
In-Reply-To: <95665@nixpkgs.nixlore.dev>
References: <95665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95665#issuecomment-674852376
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found this was solved with the commit 45e2ff349fab4f61cb1cc6f4a331b47dec9b0bec
It explicitly say:
```

    * tor-browser: disable hardening by default
    
    this seems to cause crashes with certain tabs.
    relevant issue: https://github.com/NixOS/nixpkgs/issues/86356
    
    * Update pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix
    
    Co-authored-by: Jörg Thalheim <Mic92@users.noreply.github.com>
```
