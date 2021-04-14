From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] coqPackages update
Date: Wed, 14 Apr 2021 06:31:11 +0000
Message-ID: <118134.rc612971475@nixpkgs.nixlore.dev>
In-Reply-To: <118134.patch.98a1b7fa24db@nixpkgs.nixlore.dev>
References: <118134@nixpkgs.nixlore.dev> <118134.patch.98a1b7fa24db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118134#discussion_r612971475
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/coq-ext-lib/default.nix b/pkgs/development/coq-modules/coq-ext-lib/default.nix
> @@ -5,6 +5,7 @@ with lib; mkCoqDerivation rec {
>    owner = "coq-ext-lib";
>    inherit version;
>    defaultVersion = with versions; switch coq.coq-version [
> +    { case = "8.13";             out = "0.11.3"; }
>      { case = range "8.8" "8.12"; out = "0.11.3"; }

```suggestion
    { case = range "8.8" "8.13"; out = "0.11.3"; }
```
