From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ArchiSteamFarm: 5.4.5.2 -> 5.4.6.3
Date: Wed, 07 Jun 2023 14:03:19 +0000
Message-ID: <236341.rc1221658503@nixpkgs.nixlore.dev>
In-Reply-To: <236341.patch.163844f3131b@nixpkgs.nixlore.dev>
References: <236341@nixpkgs.nixlore.dev> <236341.patch.163844f3131b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236341#discussion_r1221658503
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ArchiSteamFarm/default.nix b/pkgs/applications/misc/ArchiSteamFarm/default.nix
> @@ -1,25 +1,23 @@
> [...]
> +  version = "5.4.6.3";
>  
>    src = fetchFromGitHub {
>      owner = "justarchinet";
>      repo = pname;
>      rev = version;
> -    sha256 = "sha256-l3qcdgTTpbI4Jdy1jpzyCiAFglJfzBHkb6hLIZ4hDKQ=";
> +    sha256 = "sha256-TAGb3LPS0Jpm3dGGkQbrtTBFCE/xos2ZbNq5UwnrGZY=";

```suggestion
    hash = "sha256-TAGb3LPS0Jpm3dGGkQbrtTBFCE/xos2ZbNq5UwnrGZY=";
```
