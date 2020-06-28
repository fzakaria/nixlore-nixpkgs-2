From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] age: unstable-2020-03-25 -> v1.0.0-beta4
Date: Sun, 28 Jun 2020 15:43:55 +0000
Message-ID: <91728.rc446665943@nixpkgs.nixlore.dev>
In-Reply-To: <91728.patch.c7f29765fe65@nixpkgs.nixlore.dev>
References: <91728@nixpkgs.nixlore.dev> <91728.patch.c7f29765fe65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91728#discussion_r446665943
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/age/default.nix b/pkgs/tools/security/age/default.nix
> @@ -14,8 +14,8 @@ buildGoModule rec {
>    src = fetchFromGitHub {
>      owner = "FiloSottile";
>      repo = "age";
> -    rev = "f0f8092d60bb96737fa096c29ec6d8adb5810390";
> -    sha256 = "079kfc8d1pr39hr4qnx48kviyzwg4p8m4pz0bdkypns4aq8ppbfk";
> +    rev = "v1.0.0-beta4";

```suggestion
    rev = "v${version}";
```
