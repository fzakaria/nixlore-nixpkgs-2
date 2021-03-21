From: "ishan9299" <ishan9299@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdm.service: Two services allocated for the same bus name org.gnome.DisplayManager, refusing operation
Date: Sun, 21 Mar 2021 23:47:43 +0000
Message-ID: <108672.c803682790@nixpkgs.nixlore.dev>
In-Reply-To: <108672@nixpkgs.nixlore.dev>
References: <108672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108672#issuecomment-803682790
X-GitHub-Login: ishan9299
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryantm I had the same problem I removed 
these options:-
```nix
  security = {
    hideProcessInformation = true;
    protectKernelImage = true;
  };
```
