From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gocyclo: Update gocyclo to upstream v0.3.1
Date: Fri, 28 Jan 2022 12:08:38 +0000
Message-ID: <145102.rc794449566@nixpkgs.nixlore.dev>
In-Reply-To: <145102.rc759660444@nixpkgs.nixlore.dev>
References: <145102@nixpkgs.nixlore.dev> <145102.rc759660444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145102#discussion_r794449566
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gocyclo/default.nix b/pkgs/development/tools/gocyclo/default.nix
> @@ -1,26 +1,24 @@
> [...]
>    };
>  
>    meta = with lib; {
> -    description = "Calculate cyclomatic complexities of functions in Go source code";
> -    homepage = "https://github.com/alecthomas/gocyclo";
> +    description =
> +      "Calculate cyclomatic complexities of functions in Go source code";
> +    homepage = "https://github.com/fzipp/gocyclo";

So the project hasn't been transferred... just that a random developer forked it. Worth briefly mentioning that we're pulling sources from another authot now.
