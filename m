From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.buildDunePackage: Drop support for useDune2
Date: Tue, 18 Apr 2023 06:15:21 +0000
Message-ID: <225044.rc1169540825@nixpkgs.nixlore.dev>
In-Reply-To: <225044.patch.15371087f4c4@nixpkgs.nixlore.dev>
References: <225044@nixpkgs.nixlore.dev> <225044.patch.15371087f4c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225044#discussion_r1169540825
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/ocaml.section.md b/doc/languages-frameworks/ocaml.section.md
> @@ -104,7 +104,7 @@ buildDunePackage rec {
>    pname = "wtf8";
>    version = "1.0.2";
>  
> -  useDune2 = true;
> +  duneVersion = "2";

Please remove this line.
