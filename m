From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qt5: fix build with Darwin sandbox enabled
Date: Tue, 13 Jun 2023 17:09:32 +0000
Message-ID: <234122.rc1228452144@nixpkgs.nixlore.dev>
In-Reply-To: <234122.patch.d014e56db450@nixpkgs.nixlore.dev>
References: <234122@nixpkgs.nixlore.dev> <234122.patch.d014e56db450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234122#discussion_r1228452144
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/qtpass/default.nix b/pkgs/applications/misc/qtpass/default.nix
> @@ -34,6 +34,9 @@ mkDerivation rec {
>      })
>    ];
>  
> +  # HACK `propagatedSandboxProfile` does not appear to actually propagate the sandbox profile

```suggestion
  # HACK `propagatedSandboxProfile` does not appear to actually propagate the sandbox profile from `qt5.qtbase`
```
