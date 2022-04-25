From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clementine: 1.4.0rc1 -> unstable-2022-04-11
Date: Mon, 25 Apr 2022 16:14:09 +0000
Message-ID: <170244.rc857802880@nixpkgs.nixlore.dev>
In-Reply-To: <170244.patch.1a9e59acb740@nixpkgs.nixlore.dev>
References: <170244@nixpkgs.nixlore.dev> <170244.patch.1a9e59acb740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170244#discussion_r857802880
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/clementine/default.nix b/pkgs/applications/audio/clementine/default.nix
> @@ -51,24 +51,17 @@ let
> [...]
> -    sha256 = "1rqk0hrsn8f8bjk0j0vq1af0ygy6xx7qi9fw0jjw2cmj6kzckyi2";
> +    rev = "250024e117fbe5fae7c62b9c8e655d66412a6ed7";
> +    sha256 = "06fcbs3wig3mh711iypyj49qm5246f7qhvgvv8brqfrd8cqyh6qf";
>    };
>  
>    patches = [
>      ./clementine-spotify-blob.patch
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
