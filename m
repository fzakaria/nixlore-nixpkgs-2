From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] armcord: 3.2.4 -> 3.2.4-libwebp
Date: Sat, 07 Oct 2023 18:42:26 +0000
Message-ID: <259594.rc1349560521@nixpkgs.nixlore.dev>
In-Reply-To: <259594.patch.c33d71b7ff47@nixpkgs.nixlore.dev>
References: <259594@nixpkgs.nixlore.dev> <259594.patch.c33d71b7ff47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259594#discussion_r1349560521
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/armcord/default.nix b/pkgs/applications/networking/instant-messengers/armcord/default.nix
> @@ -40,19 +40,20 @@
>  stdenv.mkDerivation rec {
>    pname = "armcord";
>    version = "3.2.4";
> +  release-name="3.2.4-libwebp";

```suggestion
  version = "3.2.4-libwebp";
```
