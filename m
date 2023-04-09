From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mpvScripts.{blacklistExtensions, seekTo}: Init at unstable-2022-10-02
Date: Sun, 09 Apr 2023 16:22:39 +0000
Message-ID: <219349.rc1161309511@nixpkgs.nixlore.dev>
In-Reply-To: <219349.patch.589d611a40b9@nixpkgs.nixlore.dev>
References: <219349@nixpkgs.nixlore.dev> <219349.patch.589d611a40b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219349#discussion_r1161309511
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/seek-to.nix b/pkgs/applications/video/mpv/scripts/seek-to.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +let src = fetchFromGitHub {
> +      owner = "occivink"; repo = "mpv-scripts";
> +      rev = "af360f332897dda907644480f785336bc93facf1";
> +      hash = "sha256-KdCrUkJpbxxqmyUHksVVc8KdMn8ivJeUA2eerFZfEE8=";
> +    };
> +    version = "unstable-2022-10-02";
> +in

```suggestion
let
  src = fetchFromGitHub {
    owner = "occivink";
    repo = "mpv-scripts";
    rev = "af360f332897dda907644480f785336bc93facf1";
    hash = "sha256-KdCrUkJpbxxqmyUHksVVc8KdMn8ivJeUA2eerFZfEE8=";
  };
  version = "unstable-2022-10-02";
in
```
