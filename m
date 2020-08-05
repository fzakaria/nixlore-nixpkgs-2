From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt applications segfaults
Date: Wed, 05 Aug 2020 08:15:37 +0000
Message-ID: <94645.c669052134@nixpkgs.nixlore.dev>
In-Reply-To: <94645@nixpkgs.nixlore.dev>
References: <94645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94645#issuecomment-669052134
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
{
  fonts.fontconfig.enable = true;
  fonts.fonts = with pkgs; [
    corefonts
    terminus_font
    dejavu_fonts
    source-code-pro
    source-sans-pro
    source-serif-pro
    lato
    liberastika
    paratype-pt-sans
    paratype-pt-mono
    paratype-pt-serif
    material-icons
    font-awesome-ttf
    roboto
  ];
}
```

There's `/etc/fonts/2.11/fonts.conf`: https://gist.github.com/suhr/6f22f133b406aecd3321185495591799
