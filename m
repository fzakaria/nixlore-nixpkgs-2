From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix obs-browser
Date: Fri, 11 Jun 2021 15:14:16 +0000
Message-ID: <126505.rc650059798@nixpkgs.nixlore.dev>
In-Reply-To: <126505.patch.40e8cd7214ba@nixpkgs.nixlore.dev>
References: <126505@nixpkgs.nixlore.dev> <126505.patch.40e8cd7214ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126505#discussion_r650059798
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/default.nix b/pkgs/applications/video/obs-studio/default.nix
> @@ -53,6 +53,14 @@ in mkDerivation rec {
>      fetchSubmodules = true;
>    };
>  
> +  patches = [
> +    # Lets obs-browser build against CEF 90.1.0+

can we upstream these patches and add a link to them here?
