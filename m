From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] python38: fix find_library patch logic
Date: Tue, 12 Jan 2021 03:59:48 +0000
Message-ID: <108601.c758381684@nixpkgs.nixlore.dev>
In-Reply-To: <108601@nixpkgs.nixlore.dev>
References: <108601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108601#issuecomment-758381684
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that's a different PR, it's fixed on staging:
```
[19:59:14] jon@nixos ~/projects/nixpkgs (staging)
$ nix-build -A pythonPackages.cffi
/nix/store/g89a608k243ji97s9knc05k3z6rkyn2x-python2.7-cffi-1.14.4
```
