From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Thu, 25 Dec 2025 10:06:10 +0000
Message-ID: <216245.c3691259929@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-3691259929
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just want to mention, I tried executing `howdy-gtk` just to try in a `nixpkgs-review` shell and I got the following after entering my password in a popup by polkit for authentification : `Error executing /nix/store/9czwf59hwcvgissaw2kzrakdnsj1sgfk-howdy-3.0.0/lib/howdy-gtk/init.py: Permission denied`
> 
> Maybe a proper way to test this PR would be to use the module/import it and configure it properly, instead of testing inside the `nix-shell` env.

I imported the module and configured it. same error
```
❯ howdy-gtk 
Error executing /nix/store/9czwf59hwcvgissaw2kzrakdnsj1sgfk-howdy-3.0.0/lib/howdy-gtk/init.py: Permission denied

```
