From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.VST: 2.7.1 -> 2.8
Date: Wed, 16 Jun 2021 12:51:41 +0000
Message-ID: <127079.rc652657344@nixpkgs.nixlore.dev>
In-Reply-To: <127079.patch.67b5290b30e1@nixpkgs.nixlore.dev>
References: <127079@nixpkgs.nixlore.dev> <127079.patch.67b5290b30e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127079#discussion_r652657344
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/compcert/default.nix b/pkgs/development/coq-modules/compcert/default.nix
> @@ -15,7 +15,8 @@ let compcert = mkCoqDerivation rec {
>    releaseRev = v: "v${v}";
>  
>    defaultVersion =  with versions; switch coq.version [
> -      { case = range "8.8" "8.13"; out = "3.8"; }
> +      { case = range "8.8" "8.11"; out = "3.8"; }
> +      { case = range "8.2" "8.13"; out = "3.9"; }

```suggestion
      { case = range "8.12" "8.13"; out = "3.9"; }
```
