From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noise-suppression-for-voice: init at 2020-10-12
Date: Mon, 19 Oct 2020 06:54:38 +0000
Message-ID: <100688.rc507512231@nixpkgs.nixlore.dev>
In-Reply-To: <100688.patch.c24433bedb0c@nixpkgs.nixlore.dev>
References: <100688@nixpkgs.nixlore.dev> <100688.patch.c24433bedb0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100688#discussion_r507512231
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14631,6 +14631,8 @@ in
>  
>    non = callPackage ../applications/audio/non { };
>  
> +  noise-supression-for-voice = callPackage ../development/libraries/noise-suppression-for-voice { };

Oh, typo here.

```suggestion
  noise-suppression-for-voice = callPackage ../development/libraries/noise-suppression-for-voice { };
```
