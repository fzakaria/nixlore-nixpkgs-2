From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] furtherance: 1.7.0 -> 1.8.0
Date: Wed, 07 Jun 2023 13:58:39 +0000
Message-ID: <236384.rc1221651075@nixpkgs.nixlore.dev>
In-Reply-To: <236384.patch.a1768a41da3b@nixpkgs.nixlore.dev>
References: <236384@nixpkgs.nixlore.dev> <236384.patch.a1768a41da3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236384#discussion_r1221651075
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/furtherance/default.nix b/pkgs/applications/misc/furtherance/default.nix
> @@ -6,19 +6,19 @@
> [...]
> +  version = "1.8.0";
>  
>    src = fetchFromGitHub {
>      owner = "lakoliu";
>      repo = "Furtherance";
>      rev = "v${version}";
> -    sha256 = "sha256-M3k2q32/vMG9uTHk2qqUz0E4ptzxfCOrs9NMjtyxZ5Y=";
> +    sha256 = "sha256-l62k7aFyKfYWO+Z85KR8tpwts28pamINHYp/oKuHkhc=";

```suggestion
    hash = "sha256-l62k7aFyKfYWO+Z85KR8tpwts28pamINHYp/oKuHkhc=";
```
