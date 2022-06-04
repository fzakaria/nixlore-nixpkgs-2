From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apksigner: build from source
Date: Sat, 04 Jun 2022 13:18:32 +0000
Message-ID: <174082.rc889530178@nixpkgs.nixlore.dev>
In-Reply-To: <174082.patch.33dd0715aefb@nixpkgs.nixlore.dev>
References: <174082@nixpkgs.nixlore.dev> <174082.patch.33dd0715aefb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174082#discussion_r889530178
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/apksigner/default.nix b/pkgs/development/tools/apksigner/default.nix
> @@ -1,15 +1,90 @@
> [...]
> +  src = fetchgit {
> +    name = pname;
> +    url = "https://android.googlesource.com/platform/tools/apksig";
> +    rev = "platform-tools-${version}";
> +    hash = "sha256-CKvwB9Bb12QvkL/HBOwT6DhA1PI45+QnTNfwnvReGUQ=";
> +  };
> +
> +  patchPhase = ''

This should be postPatch
