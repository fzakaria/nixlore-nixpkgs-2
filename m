From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins.advanced-scene-switcher: init at 1.20.5
Date: Tue, 07 Mar 2023 01:44:19 +0000
Message-ID: <219872.rc1127254788@nixpkgs.nixlore.dev>
In-Reply-To: <219872.patch.7ed8c4cbade0@nixpkgs.nixlore.dev>
References: <219872@nixpkgs.nixlore.dev> <219872.patch.7ed8c4cbade0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219872#discussion_r1127254788
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/advanced-scene-switcher/default.nix b/pkgs/applications/video/obs-studio/plugins/advanced-scene-switcher/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  version = "1.20.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "WarmUpTill";
> +    repo = "SceneSwitcher";
> +    rev = version;
> +    sha256 = "1mbv9kwhlh4gsdqf8b56mfzgxr71mrzs8j447r6d2nhpv4crawaw";
> +    fetchSubmodules = true;

Why not use the system dependencies?
