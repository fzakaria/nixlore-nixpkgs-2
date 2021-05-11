From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: 1.20.6+k3s1 -> 1.21.0+k3s1
Date: Tue, 11 May 2021 08:53:04 +0000
Message-ID: <122514.rc629977798@nixpkgs.nixlore.dev>
In-Reply-To: <122514.patch.a10ede5a5a33@nixpkgs.nixlore.dev>
References: <122514@nixpkgs.nixlore.dev> <122514.patch.a10ede5a5a33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122514#discussion_r629977798
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/default.nix b/pkgs/applications/networking/cluster/k3s/default.nix
> @@ -137,6 +138,10 @@ let
>      nativeBuildInputs = [ git pkg-config ];

Is git still required?

```suggestion
    nativeBuildInputs = [ pkg-config ];
```
