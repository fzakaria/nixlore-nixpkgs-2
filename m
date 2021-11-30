From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Vscode/vscodium add use wayland
Date: Tue, 30 Nov 2021 00:07:54 +0000
Message-ID: <147945.c982146886@nixpkgs.nixlore.dev>
In-Reply-To: <147945@nixpkgs.nixlore.dev>
References: <147945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147945#issuecomment-982146886
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my personal configuration I do 

```nix
      wrapProgram $out/bin/codium --add-flags \
        "--enable-features=UseOzonePlatform --ozone-platform=wayland"
```

which Is a bit nicer. This should also be used in `nixosTests.vscodium.wayland`
