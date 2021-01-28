From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obs-studio: 26.0.2 -> 26.1.2
Date: Thu, 28 Jan 2021 20:26:43 +0000
Message-ID: <111029.rc566385238@nixpkgs.nixlore.dev>
In-Reply-To: <111029.patch.97a7c0209b9f@nixpkgs.nixlore.dev>
References: <111029@nixpkgs.nixlore.dev> <111029.patch.97a7c0209b9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111029#discussion_r566385238
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/default.nix b/pkgs/applications/video/obs-studio/default.nix
> @@ -40,13 +40,13 @@ let
> [...]
>    pname = "obs-studio";
> -  version = "26.0.2";
> +  version = "26.1.2";
>  
>    src = fetchFromGitHub {
>      owner = "obsproject";
>      repo = "obs-studio";
>      rev = "refs/tags/${version}";

```suggestion
    rev = version;
```
