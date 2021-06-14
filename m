From: "alsoijw" <alsoijw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AMD random video crash
Date: Mon, 14 Jun 2021 17:01:39 +0000
Message-ID: <126771.c860842080@nixpkgs.nixlore.dev>
In-Reply-To: <126771@nixpkgs.nixlore.dev>
References: <126771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126771#issuecomment-860842080
X-GitHub-Login: alsoijw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If anyone is wondering how to roll back the package version.
```
git clone https://github.com/NixOS/nixpkgs
cd nixpkgs/
git checkout nixos-21.05
git revert 9380cb3
sudo nixos-rebuild switch -I nixpkgs=$(pwd)
```

I've already rebuilt the system, checking to see if it fixed the bug. This does not require recompiling the programs, so it is fast enough.
