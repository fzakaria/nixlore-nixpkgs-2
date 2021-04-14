From: "larsr" <larsr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] coqPackages update
Date: Wed, 14 Apr 2021 09:17:40 +0000
Message-ID: <118134.rc613080802@nixpkgs.nixlore.dev>
In-Reply-To: <118134.rc612972228@nixpkgs.nixlore.dev>
References: <118134@nixpkgs.nixlore.dev> <118134.rc612972228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118134#discussion_r613080802
X-GitHub-Login: larsr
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

ok
