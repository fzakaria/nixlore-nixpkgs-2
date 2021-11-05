From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rdkafka: 1.8.0 -> 1.8.2
Date: Fri, 05 Nov 2021 08:16:27 +0000
Message-ID: <144626.r798588569@nixpkgs.nixlore.dev>
In-Reply-To: <144626@nixpkgs.nixlore.dev>
References: <144626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144626#pullrequestreview-798588569
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I don't have merge privs but this seems reasonable. Built locally on nixos-21.05 x86_64.

```
$ nix build -L --no-link 'github:gsebil08/nixpkgs/rdkafka/bump1.8.2#rdkafka'
```

Reviewed-by: endgame <endgame@users.noreply.github.com>
