From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] doc: document nixpkgs-fmt rules
Date: Mon, 03 May 2021 15:35:39 +0000
Message-ID: <121306.rc625173173@nixpkgs.nixlore.dev>
In-Reply-To: <121306.rc625163846@nixpkgs.nixlore.dev>
References: <121306@nixpkgs.nixlore.dev> <121306.rc625163846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121306#discussion_r625173173
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/coding-conventions.chapter.md b/doc/contributing/coding-conventions.chapter.md
> @@ -171,7 +285,7 @@
>  
>  - Arguments should be listed in the order they are used, with the exception of `lib`, which always goes first.
>  
> -- The top-level `lib` must be used in the master and 21.05 branch over its alias `stdenv.lib` as it now causes evaluation errors when aliases are disabled which is the case for ofborg.
> +- The top-level `lib` must be used in the master and 21.05 branches over its alias `stdenv.lib` as it now causes evaluation errors when aliases are disabled (which is the case for the `ofborg` GitHub bot).

Do you mean this to say "master and 21.05 release branches" or "master branch and 21.05 release branch"? If it's the former, I don't think master is a RB, and if it's the latter, I'm not sure it's necessary.
