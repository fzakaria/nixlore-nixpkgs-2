From: "rbjorklin" <rbjorklin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 1password-gui doesn't support PAM
Date: Sat, 18 Nov 2023 04:03:06 +0000
Message-ID: <240810.c1817363146@nixpkgs.nixlore.dev>
In-Reply-To: <240810@nixpkgs.nixlore.dev>
References: <240810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240810#issuecomment-1817363146
X-GitHub-Login: rbjorklin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please use the module, not the package. This is expected behaviour.

It's not obvious to me what this means. Should I be doing this?
```nix
programs = {
    _1password.enable = true;
    _1password-gui.enable = true;
    _1password-gui.polkitPolicyOwners = [ "rbjorklin" ];
};
```
