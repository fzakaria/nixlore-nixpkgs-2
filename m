From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotools: 2021-01-13 -> 0.1.10
Date: Sat, 26 Mar 2022 22:50:46 +0000
Message-ID: <165885.rc835821250@nixpkgs.nixlore.dev>
In-Reply-To: <165885.patch.fb09c4717c5b@nixpkgs.nixlore.dev>
References: <165885@nixpkgs.nixlore.dev> <165885.patch.fb09c4717c5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165885#discussion_r835821250
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gotools/default.nix b/pkgs/development/tools/gotools/default.nix
> @@ -53,4 +52,12 @@ buildGoModule rec {
> [...]
>    # In this case tools is heavily coupled with go itself and embeds paths.
>    allowGoReference = true;
> +
> +  meta = with lib; {
> +    description = "Additional tools for Go development";
> +    homepage = "http://go.googlesource.com/tools";
> +    license = licenses.bsd3;
> +    platforms = platforms.unix ++ platforms.darwin;

Default for `buildGoModule`.
```suggestion
```
