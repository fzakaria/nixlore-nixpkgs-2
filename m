From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add TensorRT packages
Date: Wed, 22 Jun 2022 03:25:36 +0000
Message-ID: <178397.c1162594095@nixpkgs.nixlore.dev>
In-Reply-To: <178397@nixpkgs.nixlore.dev>
References: <178397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178397#issuecomment-1162594095
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SomeoneSerge With my latest changes, you should now be able to reproduce the error I was describing on matrix (from before creating this draft PR) by running `NIXPKGS_ALLOW_UNFREE=1 nix-build -A python39Packages.tensorrt`.  I'm not sure whether the `checkPhase` I have written is appropriate for normal regression testing once we have this working, but it makes testing changes at this stage easier.
