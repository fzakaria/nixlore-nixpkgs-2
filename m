From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Reduce netboot image
Date: Wed, 11 May 2022 14:08:21 +0000
Message-ID: <171666.rc870349826@nixpkgs.nixlore.dev>
In-Reply-To: <171666.rc870118442@nixpkgs.nixlore.dev>
References: <171666@nixpkgs.nixlore.dev> <171666.rc870118442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171666#discussion_r870349826
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git/default.nix b/pkgs/applications/version-management/git-and-tools/git/default.nix
> @@ -384,6 +384,7 @@ stdenv.mkDerivation {
>        handle very large projects with speed and efficiency.
>      '';
>  
> +    outputsToInstall = [ "out" "doc" "man" ];

Seems to have fixed.
How to reproduce a test on a local system?
