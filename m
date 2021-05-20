From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lens becomes unresponsive when trying to download logs.
Date: Thu, 20 May 2021 16:05:36 +0000
Message-ID: <123688.c845250334@nixpkgs.nixlore.dev>
In-Reply-To: <123688@nixpkgs.nixlore.dev>
References: <123688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123688#issuecomment-845250334
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looking at
```
Trace
    at App.<anonymous> (/nix/store/88qdw694lfw6r1cck4gp4irr0310awwz-lens-4.2.4-extracted/resources/app.asar/static/build/main.js:1:189261)
```
I tried to open the main.js file but I only have `/nix/store/88qdw694lfw6r1cck4gp4irr0310awwz-lens-4.2.4-extracted/resources/app.asar`
```
$ file /nix/store/88qdw694lfw6r1cck4gp4irr0310awwz-lens-4.2.4-extracted/resources/app.asar                                                                                                    
/nix/store/88qdw694lfw6r1cck4gp4irr0310awwz-lens-4.2.4-extracted/resources/app.asar: data
```
Is that some appimage trickery ?
