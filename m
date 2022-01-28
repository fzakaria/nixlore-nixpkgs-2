From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gocyclo: Update gocyclo to upstream v0.3.1
Date: Fri, 28 Jan 2022 07:31:47 +0000
Message-ID: <145102.rc794260150@nixpkgs.nixlore.dev>
In-Reply-To: <145102.rc759660444@nixpkgs.nixlore.dev>
References: <145102@nixpkgs.nixlore.dev> <145102.rc759660444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145102#discussion_r794260150
X-GitHub-Login: vs49688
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

There's not really a statement for this, if you look at https://github.com/alecthomas/gocyclo, you'll see it's forked from https://github.com/fzipp/gocyclo, which is _vastly_ more up-to-date.

Perhaps just a note in the commit message?
