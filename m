From: "jshcmpbll" <jshcmpbll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] davinci-resolve.beta: init at 17.4.6
Date: Tue, 05 Apr 2022 16:57:24 +0000
Message-ID: <167113.rc843056082@nixpkgs.nixlore.dev>
In-Reply-To: <167113.rc842628940@nixpkgs.nixlore.dev>
References: <167113@nixpkgs.nixlore.dev> <167113.rc842628940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167113#discussion_r843056082
X-GitHub-Login: jshcmpbll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/davinci-resolve/default.nix b/pkgs/applications/video/davinci-resolve/default.nix
> @@ -1,179 +1,39 @@
> [...]
> +  generic = args:
> +    let
> +      imported = import ./generic.nix args;
> +    in
> +    callPackage imported { };
> +  studio = args:
> +    let
> +      imported = import ./studio.nix args;

Love it. Good point!
