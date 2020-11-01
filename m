From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add fetcher: fetchFromSourcehut
Date: Sun, 01 Nov 2020 12:49:34 +0000
Message-ID: <102225.c720083199@nixpkgs.nixlore.dev>
In-Reply-To: <102225@nixpkgs.nixlore.dev>
References: <102225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102225#issuecomment-720083199
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wouldn't it be easer to use one attribute for users and one for groups?

```nix
src = fetchFromSourcehut {
  user = "sourcehut";
  repo = "core.sr.ht";
  rev = ...;
  sha256 = ...;
};
```

```nix
src = fetchFromSourcehut {
  group = "sourcehuters";
  repo = "core.sr.ht";
  rev = ...;
  sha256 = ...;
};
```
