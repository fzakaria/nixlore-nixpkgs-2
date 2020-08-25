From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libsodium: feed c2hs dependency
Date: Tue, 25 Aug 2020 12:31:09 +0000
Message-ID: <96266.rc476410810@nixpkgs.nixlore.dev>
In-Reply-To: <96266.patch.68a6c74c3b2c@nixpkgs.nixlore.dev>
References: <96266@nixpkgs.nixlore.dev> <96266.patch.68a6c74c3b2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96266#discussion_r476410810
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1330,6 +1330,10 @@ self: super: {
>    # https://github.com/ennocramer/monad-dijkstra/issues/4
>    monad-dijkstra = dontCheck (doJailbreak super.monad-dijkstra);

```suggestion

  # Fixed upstream but not released to Hackage yet:
  # https://github.com/k0001/hs-libsodium/issues/2
```

We generally try to keep comments like this in the nixpkgs code so that it is easy for the nixpkgs maintainers to know when overrides can be removed.
