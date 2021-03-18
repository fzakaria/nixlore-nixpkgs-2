From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dockerTools.streamLayeredImage: add fakeRootCommands option
Date: Thu, 18 Mar 2021 16:18:46 +0000
Message-ID: <116749.rc597033983@nixpkgs.nixlore.dev>
In-Reply-To: <116749.patch.057c7a2d58d2@nixpkgs.nixlore.dev>
References: <116749@nixpkgs.nixlore.dev> <116749.patch.057c7a2d58d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116749#discussion_r597033983
X-GitHub-Login: roberth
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

Please (also) document this in the docs: https://github.com/NixOS/nixpkgs/blob/master/doc/builders/images/dockertools.section.md

Same for relevant info from the PR description and discourse message.
