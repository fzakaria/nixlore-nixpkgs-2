From: "Ashe" <Ashe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: Runescape (3)
Date: Sat, 22 May 2021 22:37:16 +0000
Message-ID: <124069.c846471815@nixpkgs.nixlore.dev>
In-Reply-To: <124069@nixpkgs.nixlore.dev>
References: <124069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124069#issuecomment-846471815
X-GitHub-Login: Ashe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand, I guess I should close this issue since unless there's a long-term fix then your NUR repo is the best thing we can do. Closing the issue, with hopes that people wanting to play RS3 use [your repo](https://github.com/nix-community/nur-combined/blob/master/repos/metadark/pkgs/games/runescape-launcher/default.nix). I did this with with:
```bash
nix-shell -p nur.repos.metadark.runescape-launcher
```

Thanks again @kira-bruneau !
