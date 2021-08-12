From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] phosh: 0.12.1 -> 0.13.1
Date: Thu, 12 Aug 2021 03:26:51 +0000
Message-ID: <133559.rc687347542@nixpkgs.nixlore.dev>
In-Reply-To: <133559.patch.3c843d19845a@nixpkgs.nixlore.dev>
References: <133559@nixpkgs.nixlore.dev> <133559.patch.3c843d19845a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133559#discussion_r687347542
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/phoc/default.nix b/pkgs/applications/misc/phoc/default.nix
> @@ -39,8 +39,8 @@ in stdenv.mkDerivation rec {
>    version = "0.8.0";
>  
>    src = fetchFromGitLab {
> -    domain = "source.puri.sm";
> -    owner = "Librem5";
> +    domain = "gitlab.gnome.org";
> +    owner = "World/Phosh";

Consider using `fetchFromGitLab`'s `group` parameter:
```
group = "World";
owner = "Phosh";
```
