From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmesode: 0.9.3 -> 0.10.1
Date: Sat, 26 Dec 2020 19:48:14 +0000
Message-ID: <107643.rc549025195@nixpkgs.nixlore.dev>
In-Reply-To: <107643.patch.7a27de1418a0@nixpkgs.nixlore.dev>
References: <107643@nixpkgs.nixlore.dev> <107643.patch.7a27de1418a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107643#discussion_r549025195
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libmesode/default.nix b/pkgs/development/libraries/libmesode/default.nix
> @@ -2,23 +2,15 @@
> [...]
> -    (fetchpatch {
> -      name = "fix-ssl-certificate-verification.diff";
> -      url = "https://github.com/profanity-im/libmesode/commit/532ed1e9d3e71e5bea0752e03dbacd4139d750d1.diff";
> -      sha256 = "140jp7xzskik0sb6aqjsw7z477a124cxl7dkm80m2nyzjng4pzg5";
> -    })
> -  ];
> -
>    nativeBuildInputs = [ autoreconfHook pkgconfig ];

```suggestion
  nativeBuildInputs = [ autoreconfHook pkg-config ];
```
