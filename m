From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nerd-dictation: init at unstable-2022-07-12
Date: Fri, 05 Aug 2022 18:10:52 +0000
Message-ID: <185148.rc939055546@nixpkgs.nixlore.dev>
In-Reply-To: <185148.patch.2024f7d11d5c@nixpkgs.nixlore.dev>
References: <185148@nixpkgs.nixlore.dev> <185148.patch.2024f7d11d5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185148#discussion_r939055546
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/kaldi/default.nix b/pkgs/tools/audio/kaldi/default.nix
> @@ -23,22 +23,22 @@ let
>  in
>  stdenv.mkDerivation {
>    pname = "kaldi";
> -  version = "2021-12-03";
> +  version = "2022-07-20";

```suggestion
  version = "unstable-2022-07-20";
```
