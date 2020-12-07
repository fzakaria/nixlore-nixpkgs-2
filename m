From: "dbirks" <dbirks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lens: init at 3.6.7
Date: Mon, 07 Dec 2020 15:23:17 +0000
Message-ID: <101325.c739986246@nixpkgs.nixlore.dev>
In-Reply-To: <101325@nixpkgs.nixlore.dev>
References: <101325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101325#issuecomment-739986246
X-GitHub-Login: dbirks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm on different system now, but I haven't been able to get the same errors as you yet. :slightly_frowning_face: 

I do have my configuration.nix in git now if you want to compare.:
https://github.com/dbirks/dotfiles/blob/master/nixos/etc/nixos/configuration.nix

I wonder if something in this section in `services` is what's making the difference:

```
    gnome3 = {
      core-os-services.enable = true;
      core-shell.enable = true;
      core-utilities.enable = true;
    };
```
