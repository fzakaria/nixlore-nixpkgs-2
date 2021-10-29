From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] handbrake: 1.3.3 -> 1.4.2
Date: Fri, 29 Oct 2021 13:28:36 +0000
Message-ID: <143654.rc739233668@nixpkgs.nixlore.dev>
In-Reply-To: <143654.patch.47e826ea805a@nixpkgs.nixlore.dev>
References: <143654@nixpkgs.nixlore.dev> <143654.patch.47e826ea805a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143654#discussion_r739233668
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/handbrake/default.nix b/pkgs/applications/video/handbrake/default.nix
> @@ -7,85 +7,119 @@
> [...]
> -  AudioToolbox ? null,
> -  Foundation ? null,
> -  libobjc ? null,
> -  VideoToolbox ? null,
> +, AudioToolbox ? null
> +, Foundation ? null
> +, libobjc ? null
> +, VideoToolbox ? null

```suggestion
, AudioToolbox
, Foundation
, libobjc
, VideoToolbox
```

if this change would cause an eval error it means the package is broken on darwin and misses some inherits.
