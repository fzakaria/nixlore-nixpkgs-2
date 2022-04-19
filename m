From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Tue, 19 Apr 2022 01:50:59 +0000
Message-ID: <161788.c1101914355@nixpkgs.nixlore.dev>
In-Reply-To: <161788@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#issuecomment-1101914355
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There should be a new step to optionally allow unfree software. It needs a text that explains what that means "NixOS is fully open source, but it also provides software packages with unfree licenses. by default unfree packages are not allowed, but you can enable it here" ...

enabling the option adds 

```
  nixpkgs.config = {
    allowUnfree = true;
  };
```

not enabling it removes the unfree packages. log which packages are removed, so the user would see it in a verbose log
