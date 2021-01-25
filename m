From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spglib: init at 1.16.0
Date: Mon, 25 Jan 2021 23:37:14 +0000
Message-ID: <110753.c767182049@nixpkgs.nixlore.dev>
In-Reply-To: <110753@nixpkgs.nixlore.dev>
References: <110753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110753#issuecomment-767182049
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do have a suggestion or do you know of a similar case?

The change would probably need to happen on the python side because it would be easier. There we could do something like in the python top level file:

```
spglib = callPackages ../.. {
  inherit (pkgs.spglib) src;
};
```

But I am not sure if this would be a good idea.
