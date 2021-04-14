From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] coqPackages update
Date: Wed, 14 Apr 2021 06:32:55 +0000
Message-ID: <118134.rc612972228@nixpkgs.nixlore.dev>
In-Reply-To: <118134.patch.31dfd3e1aefe@nixpkgs.nixlore.dev>
References: <118134@nixpkgs.nixlore.dev> <118134.patch.31dfd3e1aefe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118134#discussion_r612972228
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/equations/default.nix b/pkgs/development/coq-modules/equations/default.nix
> @@ -6,6 +6,7 @@ with lib; mkCoqDerivation {
>    repo = "Coq-Equations";
>    inherit version;
>    defaultVersion = switch coq.coq-version [
> +    { case = "8.13"; out = "1.2.4+coq8.13"; }
>      { case = "8.12"; out = "1.2.3+coq8.12"; }
>      { case = "8.11"; out = "1.2.3+coq8.11"; }

Version 1.2.4 is also available for Coq 8.11 and 8.12. Can you please also update those?
