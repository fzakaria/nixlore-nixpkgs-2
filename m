From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddnet: 15.5.4 -> 15.6.2
Date: Fri, 05 Nov 2021 08:13:06 +0000
Message-ID: <144710.c961700735@nixpkgs.nixlore.dev>
In-Reply-To: <144710@nixpkgs.nixlore.dev>
References: <144710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144710#issuecomment-961700735
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am getting a build error, could you please double-check the hash?:
```
$ nix run 'github:ElXreno/nixpkgs/package-ddnet-15.6#ddnet'
error: hash mismatch in fixed-output derivation '/nix/store/sx8xxsk9vhrh2xs6qf4vz610avas347h-source.drv':
         specified: sha256-81xW82LPeqb+O56NC0q0ThkiRfzc/X9xT52b9XxWqV0=
            got:    sha256-5nAdmPUAvmFVcdupggNPfct1dVRKy7hJDJ8jQys/VNM=
error: 1 dependencies of derivation '/nix/store/3zs9f26zfc4m8f0gq51jwkil73v3kpa2-ddnet-15.6.drv' failed to build
```
