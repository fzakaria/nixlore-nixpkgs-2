From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.gradio: init at 3.20.1
Date: Sun, 23 Jul 2023 17:55:51 +0000
Message-ID: <241558.rc1271502066@nixpkgs.nixlore.dev>
In-Reply-To: <241558.patch.c11849c760e4@nixpkgs.nixlore.dev>
References: <241558@nixpkgs.nixlore.dev> <241558.patch.c11849c760e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241558#discussion_r1271502066
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3596,6 +3596,10 @@ self: super: with self; {
>  
>    ffmpeg-progress-yield = callPackage ../development/python-modules/ffmpeg-progress-yield { };
>  
> +  ffmpy = callPackage ../development/python-modules/ffmpy {
> +    ffmpeg = pkgs.ffmpeg-headless;
> +  };

```suggestion
  ffmpy = callPackage ../development/python-modules/ffmpy { };
```
