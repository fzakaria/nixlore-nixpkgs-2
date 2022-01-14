From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] colima: 0.2.2 -> 0.3.1
Date: Fri, 14 Jan 2022 08:58:50 +0000
Message-ID: <154815.rc784667543@nixpkgs.nixlore.dev>
In-Reply-To: <154815.patch.1a8e642df519@nixpkgs.nixlore.dev>
References: <154815@nixpkgs.nixlore.dev> <154815.patch.1a8e642df519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154815#discussion_r784667543
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/colima/default.nix b/pkgs/applications/virtualization/colima/default.nix
> @@ -35,7 +35,7 @@ buildGoModule rec {
>      description = "Container runtimes on MacOS with minimal setup";
>      homepage = "https://github.com/abiosoft/colima";
>      license = licenses.mit;
> -    platforms = platforms.darwin;
> +    platforms = with platforms; darwin ++ linux;

It can be removed, it is the default for `buildGoModule`.
```suggestion
```
