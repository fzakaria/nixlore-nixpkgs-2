From: "urbas" <urbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.iterfzf: init at 0.5.0.20.0
Date: Sat, 16 Jan 2021 09:44:59 +0000
Message-ID: <94661.c761535620@nixpkgs.nixlore.dev>
In-Reply-To: <94661@nixpkgs.nixlore.dev>
References: <94661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94661#issuecomment-761535620
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried this change out in a pure `nix-shell` and it seems to be working:
![2021-01-16 09:29:12-iterfzf](https://user-images.githubusercontent.com/771193/104808635-74924a80-57df-11eb-9a3e-5b1ee29bff5b.gif)

The `nix-shell` expression used:
```bash
nix-shell -I nixpkgs=$(pwd) -p python3Packages.ipython python3Packages.iterfzf --pure
```
