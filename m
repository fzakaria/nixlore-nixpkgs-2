From: "Blezz-tech" <Blezz-tech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vivaldi: Add KDE's Plasma Browser Integration
Date: Wed, 21 May 2025 18:49:36 +0000
Message-ID: <239998.c2898914561@nixpkgs.nixlore.dev>
In-Reply-To: <239998@nixpkgs.nixlore.dev>
References: <239998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239998#issuecomment-2898914561
X-GitHub-Login: Blezz-tech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try the NixOS module

```nix
{
  programs.chromium = {
    enable = true;
    enablePlasmaBrowserIntegration = true;
  };
}
```

links:

- https://search.nixos.org/options?channel=unstable&show=programs.chromium.enable&from=0&size=50&sort=relevance&type=packages&query=programs.chromium.enable
- https://search.nixos.org/options?channel=unstable&show=programs.chromium.enablePlasmaBrowserIntegration&from=0&size=50&sort=relevance&type=packages&query=programs.chromium.enablePlasmaBrowserIntegration
