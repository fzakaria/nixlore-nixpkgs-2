From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] protobuf: introduce new upstream versioning scheme
Date: Fri, 06 Oct 2023 05:41:53 +0000
Message-ID: <258409.rc1348265084@nixpkgs.nixlore.dev>
In-Reply-To: <258409.patch.80aaa46d4c7d@nixpkgs.nixlore.dev>
References: <258409@nixpkgs.nixlore.dev> <258409.patch.80aaa46d4c7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258409#discussion_r1348265084
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8739,11 +8739,11 @@ self: super: with self; {
>    # Protobuf 4.x
>    protobuf = callPackage ../development/python-modules/protobuf {
>      # If a protobuf upgrade causes many Python packages to fail, please pin it here to the previous version.
> -    inherit (pkgs) protobuf;
> +    protobuf = pkgs.protobuf_24;

I believe 24 is the current default. Is this pin necessary?
