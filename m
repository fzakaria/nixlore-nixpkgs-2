From: "InLaw" <InLaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] softmaker-office: remove /bin/ls intercept
Date: Wed, 23 Sep 2020 18:49:09 +0000
Message-ID: <98413.c697875750@nixpkgs.nixlore.dev>
In-Reply-To: <98413@nixpkgs.nixlore.dev>
References: <98413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98413#issuecomment-697875750
X-GitHub-Login: InLaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How do I know when it will be available in nixos-unstable?
- current date is to old

```
nix-shell -p nix-prefetch-git  --run ' nix-prefetch-git https://github.com/nixos/nixpkgs-channels.git refs/heads/nixos-unstable '
{
  "url": "https://github.com/nixos/nixpkgs-channels.git",
  "rev": "1179840f9a88b8a548f4b11d1a03aa25a790c379",
  "date": "2020-09-19T20:38:05-07:00",
  "sha256": "00jy37wj04bvh299xgal2iik2my9l0nq6cw50r1b2kdfrji8d563",
  "fetchSubmodules": false
}

```
