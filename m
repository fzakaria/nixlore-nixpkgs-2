From: "alsvartr" <alsvartr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome extensions load error
Date: Fri, 09 Jun 2023 06:24:55 +0000
Message-ID: <236608.c1584040813@nixpkgs.nixlore.dev>
In-Reply-To: <236608@nixpkgs.nixlore.dev>
References: <236608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236608#issuecomment-1584040813
X-GitHub-Login: alsvartr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you install it with the Nix package or the extension website?

Tried both variants. Now I have
>  environment.systemPackages = with pkgs; [
    gnomeExtensions.dash-to-dock gnomeExtensions.openweather gnomeExtensions.unite
];
