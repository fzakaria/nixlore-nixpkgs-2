From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Skype for Linux: autostart doesn't work
Date: Thu, 09 Sep 2021 21:33:05 +0000
Message-ID: <136779.c916452594@nixpkgs.nixlore.dev>
In-Reply-To: <136779@nixpkgs.nixlore.dev>
References: <136779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136779#issuecomment-916452594
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can do it like this:
```nix
{
  system.activationScripts.skype = ''
    mkdir -p /usr/bin
    ln -fs /run/current-system/sw/bin/whatever-the-name-is /usr/bin/whatever-the-name-ist
  '';
}
```
