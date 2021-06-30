From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: displaycal-3.8.9.3 depends on broken python2.7-Pillow-6.2.2
Date: Wed, 30 Jun 2021 06:48:47 +0000
Message-ID: <124590.c871142108@nixpkgs.nixlore.dev>
In-Reply-To: <124590@nixpkgs.nixlore.dev>
References: <124590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124590#issuecomment-871142108
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Obviously this is far from ideal, and it will cause a build from source
```nix
# /etc/nixos/configuration.nix
{
  # ...

  nixpkgs.config.permittedInsecurePackages = [
    "python2.7-Pillow-6.2.2"
  ];

  # ...
}
```
