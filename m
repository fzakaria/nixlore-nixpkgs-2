From: "Brawl345" <Brawl345@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: blackd not working: "aiohttp dependency is not installed"
Date: Thu, 06 Apr 2023 16:11:08 +0000
Message-ID: <224991.c1499307866@nixpkgs.nixlore.dev>
In-Reply-To: <224991@nixpkgs.nixlore.dev>
References: <224991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224991#issuecomment-1499307866
X-GitHub-Login: Brawl345
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah I see, thanks for the tip! Your command does not work, same error. But this works:

```
nix-shell -p 'python3.withPackages (pkgs: [ pkgs.black ] ++ pkgs.black.optional-dependencies.d)'
```

And I can successfully use this in my home.packages :)
