From: "ORichterSec" <ORichterSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SP800-90B_EntropyAssessment: init at 1.1.6
Date: Thu, 03 Aug 2023 07:27:19 +0000
Message-ID: <246568.rc1282766935@nixpkgs.nixlore.dev>
In-Reply-To: <246568.rc1282145108@nixpkgs.nixlore.dev>
References: <246568@nixpkgs.nixlore.dev> <246568.rc1282145108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246568#discussion_r1282766935
X-GitHub-Login: ORichterSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -40389,6 +40389,8 @@ with pkgs;
>  
>    sndio = callPackage ../misc/sndio { };
>  
> +  sp800-90bEntropyAssessment = callPackage ../tools/misc/sp800-90bEntropyAssessment { };

I know the name is a bit long, but descriptive. I'm open for new naming ideas, but i think just calling it 'entropyAssessment', 'sp80090bEnt' or similar, would not be helping in terms of readability.
