From: "psydvl" <psydvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitignore: add .envrc
Date: Thu, 03 Mar 2022 04:11:21 +0000
Message-ID: <162462.c1057646714@nixpkgs.nixlore.dev>
In-Reply-To: <162462@nixpkgs.nixlore.dev>
References: <162462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162462#issuecomment-1057646714
X-GitHub-Login: psydvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a small one file: 
``` "console"
export NIXPKGS_GIT=$PWD
```

And using it like this: `nix-shell -I nixpkgs=$NIXPKGS_GIT -p programToTest`
So, mine, probably, not best to start
Also, I think each maintainer may have different values for packages in their interest
