From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] MoniqueMonosynth: init at 2022-05-02
Date: Fri, 27 May 2022 17:27:14 +0000
Message-ID: <174801.rc883807890@nixpkgs.nixlore.dev>
In-Reply-To: <174801.rc883790995@nixpkgs.nixlore.dev>
References: <174801@nixpkgs.nixlore.dev> <174801.rc883790995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174801#discussion_r883807890
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -28266,6 +28266,8 @@ with pkgs;
>  
>    mm-common = callPackage ../development/libraries/mm-common { };
>  
> +  MoniqueMonosynth = callPackage ../applications/audio/MoniqueMonosynth { };

Why not keep it `MoniqueMonosynth` this allows us to do `nix run 'nixpkgs#MoniqueMonosynth'`. Is there a guideline on which package name to choose?
