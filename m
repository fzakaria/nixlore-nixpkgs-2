From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] concatTextFile: init
Date: Thu, 02 Dec 2021 10:02:09 +0000
Message-ID: <147690.rc760935685@nixpkgs.nixlore.dev>
In-Reply-To: <147690.patch.767d56e8347c@nixpkgs.nixlore.dev>
References: <147690@nixpkgs.nixlore.dev> <147690.patch.767d56e8347c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147690#discussion_r760935685
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -322,6 +322,67 @@ rec {
> [...]
> +   * # Writes executable my-file to /nix/store/<store path>/bin/my-file
> +   * concatTextFile {
> +   *   name = "my-file";
> +   *   files = [ drv1 "${drv2}/path/to/file" ];
> +   *   executable = true;
> +   *   destination = "/bin/my-file";
> +   * }
> +   */

Could you add or move the examples to the manual?
