From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] handbrake: 1.3.3 -> 1.4.2
Date: Sun, 31 Oct 2021 08:10:59 +0000
Message-ID: <143654.rc739774001@nixpkgs.nixlore.dev>
In-Reply-To: <143654.rc739233668@nixpkgs.nixlore.dev>
References: <143654@nixpkgs.nixlore.dev> <143654.rc739233668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143654#discussion_r739774001
X-GitHub-Login: peterhoeg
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

I don't have machines for testing things on Darwin, so I'd rather leave this as-is and some enterprising soul with a mac can then clean this up later.
