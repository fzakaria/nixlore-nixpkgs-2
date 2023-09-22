From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ytui-music: init at 2.0.0-rc1
Date: Fri, 22 Sep 2023 14:55:39 +0000
Message-ID: <256702.rc1334493961@nixpkgs.nixlore.dev>
In-Reply-To: <256702.rc1334468220@nixpkgs.nixlore.dev>
References: <256702@nixpkgs.nixlore.dev> <256702.rc1334468220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256702#discussion_r1334493961
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yt/ytui-music/package.nix b/pkgs/by-name/yt/ytui-music/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  # Upstream doesn't currently have tags that would be any more meaningful than date of commit
> +  # Change this when they upstream has a proper release
> +  version = "18-09-2023";
> +
> +  src = fetchFromGitHub {
> +    owner = "sudipghimire533";
> +    repo = "ytui-music";
> +    rev = version;

fixed in https://github.com/NixOS/nixpkgs/pull/256702/commits/66733f9113ecfd9f63910008c2056bd3767d3676
