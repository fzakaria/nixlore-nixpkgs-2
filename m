From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] self: 4.5.0 -> 2017.1
Date: Thu, 31 Dec 2020 17:02:41 +0000
Message-ID: <108039.rc550561218@nixpkgs.nixlore.dev>
In-Reply-To: <108039.patch.07c276703a95@nixpkgs.nixlore.dev>
References: <108039@nixpkgs.nixlore.dev> <108039.patch.07c276703a95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108039#discussion_r550561218
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/self/default.nix b/pkgs/development/interpreters/self/default.nix
> @@ -11,16 +11,18 @@ stdenv.mkDerivation {
>    # This image can later be started with:
>    #   $ Self -s myimage.snap
>    #
> -  version = "4.5.0";
> +  version = "2017.1";
>    pname = "self";

```suggestion
  pname = "self";
  version = "2017.1";
```
