From: "welteki" <welteki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faas-cli: 0.14.2 -> 0.14.3
Date: Thu, 10 Mar 2022 12:58:31 +0000
Message-ID: <163531.rc823690904@nixpkgs.nixlore.dev>
In-Reply-To: <163531.rc823611827@nixpkgs.nixlore.dev>
References: <163531@nixpkgs.nixlore.dev> <163531.rc823611827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163531#discussion_r823690904
X-GitHub-Login: welteki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/faas-cli/default.nix b/pkgs/development/tools/faas-cli/default.nix
> @@ -10,14 +10,14 @@ in
>  buildGoModule rec {
>    pname = "faas-cli";
>    # When updating version change rev.
> -  version = "0.14.2";
> +  version = "0.14.3";
>    rev = "b1c09c0243f69990b6c81a17d7337f0fd23e7542";

Yes, you are right. This is inconvenient. Let's do the same thing we did with arkade and k3sup en just hardcode the rev to `ref/tags/${version}`
