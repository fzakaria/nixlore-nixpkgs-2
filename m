From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kopia: 0.6.2 -> 0.6.4
Date: Fri, 04 Sep 2020 22:21:00 +0000
Message-ID: <97077.c687427810@nixpkgs.nixlore.dev>
In-Reply-To: <97077@nixpkgs.nixlore.dev>
References: <97077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97077#issuecomment-687427810
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build for me on macos 10.14:

```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/yaxa64m21z0jy1cg0d6allml7z7w2lnj-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
mv: cannot move 'tmp-vendor' to 'vendor': Permission denied
```

Edit: ah but I notice it previously failed with the same error anyway, so 🤷
