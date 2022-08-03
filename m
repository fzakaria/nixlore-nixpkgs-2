From: "rski" <rski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: marksman
Date: Wed, 03 Aug 2022 08:51:26 +0000
Message-ID: <184873.c1203668771@nixpkgs.nixlore.dev>
In-Reply-To: <184873@nixpkgs.nixlore.dev>
References: <184873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184873#issuecomment-1203668771
X-GitHub-Login: rski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fwiw, I have this in my home-manager config:
```
    file."bin/marksman" = {
      source = builtins.fetchurl {
        url = "https://github.com/artempyanykh/marksman/releases/download/2022-06-23/marksman-linux";
        sha256 = "0c7zqhfbn6675f7rj11if306hg6qx97jcr6wlpmn553a8viqr6nm";
      };
      executable = true;
    };
```
