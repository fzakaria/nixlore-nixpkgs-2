From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outline: init at 0.65.2
Date: Thu, 19 Jan 2023 17:14:26 +0000
Message-ID: <161805.c1397329140@nixpkgs.nixlore.dev>
In-Reply-To: <161805@nixpkgs.nixlore.dev>
References: <161805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161805#issuecomment-1397329140
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @cab404 
the last thing missing for me is this part
```
services.outline = {
  [...]
  oidcAuthentication = {
    authUrl = "";
    clientId = (builtins.elemAt config.services.dex.settings.staticClients 0).id;
    clientSecretFile = (builtins.elemAt config.services.dex.settings.staticClients 0).secretFile;
    tokenUrl = "";
    userinfoUrl = "";
    #usernameClaim = "";
  };
};
```
This is what I currently have https://nixos.wiki/wiki/Outline

Not sure which options I do have to provide ...
