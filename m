From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ytui-music: init at 2.0.0-rc1
Date: Fri, 22 Sep 2023 14:39:59 +0000
Message-ID: <256702.rc1334474625@nixpkgs.nixlore.dev>
In-Reply-To: <256702.rc1334462236@nixpkgs.nixlore.dev>
References: <256702@nixpkgs.nixlore.dev> <256702.rc1334462236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256702#discussion_r1334474625
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yt/ytui-music/package.nix b/pkgs/by-name/yt/ytui-music/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +, youtube-dl
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "ytui-music-unstable";
> +  # Upstream doesn't currently have tags that would be any more meaningful than date of commit
> +  # Change this when they upstream has a proper release
> +  version = "18-09-2023";

I could use them with this however their usefulness in the way that I had wanted to use the field in the rest of the derivation (installChecks, passthru etc) were questionable. However as those are more optional where as the use of version in the `src` is more traditional and standard I can add the tags upstream provides.
