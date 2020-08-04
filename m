From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchurl: allow empty hash
Date: Tue, 04 Aug 2020 16:14:39 +0000
Message-ID: <89885.c668689788@nixpkgs.nixlore.dev>
In-Reply-To: <89885@nixpkgs.nixlore.dev>
References: <89885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89885#issuecomment-668689788
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@baloo note there is also 
```
error: --- TypeError ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- nix
in file: /nix/store/5zl5wpzvsg2f0vczimzxhspk6bn4brgx-source/pkgs/build-support/fetchzip/default.nix (17:2)

anonymous function at /nix/store/5zl5wpzvsg2f0vczimzxhspk6bn4brgx-source/pkgs/build-support/fetchurl/boot.nix:5:1 called with unexpected argument 'recursiveHash'
```

I wish Nixpkgs would evaluate cleanly.
