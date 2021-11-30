From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gocyclo: Update gocyclo to upstream v0.3.1
Date: Tue, 30 Nov 2021 21:07:47 +0000
Message-ID: <145102.rc759660444@nixpkgs.nixlore.dev>
In-Reply-To: <145102.patch.d99173eaa8b2@nixpkgs.nixlore.dev>
References: <145102@nixpkgs.nixlore.dev> <145102.patch.d99173eaa8b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145102#discussion_r759660444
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

Please link to some statement that legitimized the change of source url here for future reference. I like to document that we're not slipping malicious software into nixpkgs when possible.
