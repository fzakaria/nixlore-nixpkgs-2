From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SP800-90B_EntropyAssessment: init at 1.1.6
Date: Thu, 03 Aug 2023 09:44:14 +0000
Message-ID: <246568.rc1282936622@nixpkgs.nixlore.dev>
In-Reply-To: <246568.rc1282145108@nixpkgs.nixlore.dev>
References: <246568@nixpkgs.nixlore.dev> <246568.rc1282145108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246568#discussion_r1282936622
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -40389,6 +40389,8 @@ with pkgs;
>  
>    sndio = callPackage ../misc/sndio { };
>  
> +  sp800-90bEntropyAssessment = callPackage ../tools/misc/sp800-90bEntropyAssessment { };

I mean that's just it's name. There is nothing you can do about it :dagger: 

Because it's so complex, it's probably best if you use the exact upstream name: `SP800-90B_EntropyAssessment`
