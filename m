From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpu-screen-recorder: init at 1.0.0
Date: Wed, 23 Mar 2022 02:52:49 +0000
Message-ID: <165351.rc832801362@nixpkgs.nixlore.dev>
In-Reply-To: <165351.patch.9eeffe65adde@nixpkgs.nixlore.dev>
References: <165351@nixpkgs.nixlore.dev> <165351.patch.9eeffe65adde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165351#discussion_r832801362
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26380,6 +26380,10 @@ with pkgs;
>  
>    gpsprune = callPackage ../applications/misc/gpsprune { };
>  
> +  gpu-screen-recorder = callPackage ../applications/video/gpu-screen-recorder/gpu-screen-recorder-cli.nix {};

```suggestion
  gpu-screen-recorder = callPackage ../applications/video/gpu-screen-recorder {};
```
and rename the file to default
