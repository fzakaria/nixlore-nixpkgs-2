From: "vroad" <vroad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dockerTools.streamLayeredImage: add fakeRootCommands option
Date: Fri, 19 Mar 2021 03:14:05 +0000
Message-ID: <116749.rc597379218@nixpkgs.nixlore.dev>
In-Reply-To: <116749.rc597033983@nixpkgs.nixlore.dev>
References: <116749@nixpkgs.nixlore.dev> <116749.rc597033983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116749#discussion_r597379218
X-GitHub-Login: vroad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -738,6 +739,9 @@ rec {
>      created ? "1970-01-01T00:00:01Z",
>      # Optional bash script to run on the files prior to fixturizing the layer.
>      extraCommands ? "",
> +    # Optional bash script to run inside fakeroot environment.
> +    # Could be used for changing ownership of files in customisation layer.

Added documentation to that file, though not sure if it's best explanation as I'm not a native speaker of English. Please feel free to suggest changes or correct grammatical mistakes.
