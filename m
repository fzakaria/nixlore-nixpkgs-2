From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kimg: init at 0.3.0
Date: Sat, 22 Aug 2020 02:27:09 +0000
Message-ID: <95890.rc475035075@nixpkgs.nixlore.dev>
In-Reply-To: <95890.rc474777442@nixpkgs.nixlore.dev>
References: <95890@nixpkgs.nixlore.dev> <95890.rc474777442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95890#discussion_r475035075
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4828,6 +4828,8 @@ in
>  
>    kippo = callPackage ../servers/kippo { };
>  
> +  kimg = callPackage ../development/tools/misc/kimg { };

I think once all the packages are merged I'll do that.
