From: "immae" <immae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Thu, 23 Jan 2025 09:00:40 +0000
Message-ID: <225743.c2609215004@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-2609215004
X-GitHub-Login: immae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hello [@immae](https://github.com/immae), could you please explain what you mean by this please?
> 
> > where `nixpkgs-camera-working` refers to commit `5633bcff0c6162b9e4b5f1264264611e950c8ec7`.
> 
> Reporting my webcam non working on a Dell Precision 5490 and trying to make it work with what you suggested.

Basically: I upgraded my NixOS system, but I still refer to an older commit for camera stuff. Depending on whether you use flake or not this could be declared as
```
inputs.nixpkgs-camera-working.url = "github:nixos/nixpkgs?rev=5633bcff0c6162b9e4b5f1264264611e950c8ec7";
```
in a flake or
```
nixpkgs-camera-working = builtins.fetchTarball "https://github.com/nixos/nixpkgs/archive/5633bcff0c6162b9e4b5f1264264611e950c8ec7.tar.gz";
```
in non-flake situation
