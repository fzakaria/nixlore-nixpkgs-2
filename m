From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpd: 0.22.5 -> 0.22.6
Date: Fri, 26 Feb 2021 17:00:45 +0000
Message-ID: <114444.rc583782753@nixpkgs.nixlore.dev>
In-Reply-To: <114444.patch.966e16c00562@nixpkgs.nixlore.dev>
References: <114444@nixpkgs.nixlore.dev> <114444.patch.966e16c00562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114444#discussion_r583782753
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mpd/default.nix b/pkgs/servers/mpd/default.nix
> @@ -114,13 +114,13 @@ let
> [...]
> +      version = "0.22.6";
>  
>        src = fetchFromGitHub {
>          owner  = "MusicPlayerDaemon";
>          repo   = "MPD";
>          rev    = "v${version}";
> -        sha256 = "sha256-CKNw3K/z5UrTIp9ryWq7UaTz768AigaoCIcoJ4iW1j4=";
> +        sha256 = "sha256-Xu+MxMxR5u++R3lZHe6UQ+mEmRnWbN6173ZX39KS1A8=";

```suggestion
        sha256 = "Xu+MxMxR5u++R3lZHe6UQ+mEmRnWbN6173ZX39KS1A8=";
```
