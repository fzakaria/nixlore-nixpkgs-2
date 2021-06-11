From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix obs-browser
Date: Fri, 11 Jun 2021 15:21:35 +0000
Message-ID: <126505.rc650065211@nixpkgs.nixlore.dev>
In-Reply-To: <126505.rc650059798@nixpkgs.nixlore.dev>
References: <126505@nixpkgs.nixlore.dev> <126505.rc650059798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126505#discussion_r650065211
X-GitHub-Login: deviant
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

(marking as resolved as I don't expect any luck convincing them otherwise)
