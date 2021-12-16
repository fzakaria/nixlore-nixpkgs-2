From: "charlycoste" <charlycoste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: snaps created with snapTools.makeSnap are broken if used with snapd >=2.36
Date: Thu, 16 Dec 2021 11:19:47 +0000
Message-ID: <100618.c995698833@nixpkgs.nixlore.dev>
In-Reply-To: <100618@nixpkgs.nixlore.dev>
References: <100618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100618#issuecomment-995698833
X-GitHub-Login: charlycoste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I experimented the same problem with :  

```
$ snap --version 
snap    2.53.4
snapd   2.53.4
series  16
ubuntu  18.04
kernel  5.4.0-90-generic
```

and

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.0-90-generic, Ubuntu, 18.04.6 LTS (Bionic Beaver)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.4`
 - channels(mylogin): `"nixpkgs-22.05pre338428.69958994ab2"`
 - nixpkgs: `/home/mylogin/.nix-defexpr/channels/nixpkgs`
```
