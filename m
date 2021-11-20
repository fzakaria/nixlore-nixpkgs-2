From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.nbclient: remove entry point
Date: Sat, 20 Nov 2021 20:12:42 +0000
Message-ID: <146151.c974705525@nixpkgs.nixlore.dev>
In-Reply-To: <146151@nixpkgs.nixlore.dev>
References: <146151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146151#issuecomment-974705525
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to have broken `nbclient`: https://hydra.nixos.org/build/158386869

```
checking for references to /build/ in /nix/store/ccm2877zwmphld27k4qqhsjy20jjnb6i-python3.8-nbclient-0.5.8...
rm: cannot remove '/nix/store/ccm2877zwmphld27k4qqhsjy20jjnb6i-python3.8-nbclient-0.5.8/bin/.jupyter-run-wrapped': No such file or directory
```
