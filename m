From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.buildDunePackage: Drop support for useDune2
Date: Thu, 06 Apr 2023 20:33:54 +0000
Message-ID: <225044.rc1160235692@nixpkgs.nixlore.dev>
In-Reply-To: <225044.patch.15371087f4c4@nixpkgs.nixlore.dev>
References: <225044@nixpkgs.nixlore.dev> <225044.patch.15371087f4c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225044#discussion_r1160235692
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/ocaml.section.md b/doc/languages-frameworks/ocaml.section.md
> @@ -40,7 +40,7 @@ Here is a simple package example.
>  
>  - `duneVersion = "2"` ensures that Dune version 2 is used for the
>    build (this is the default; valid values are `"1"`, `"2"`, and `"3"`);
> -  note that there is also a legacy `useDune2` boolean attribute:
> +  note that there is also a deprecated `useDune2` boolean attribute:

Should I remove mention of useDune2 ?
