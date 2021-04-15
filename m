From: "attila-lendvai" <attila-lendvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c2ffi: init at 2021-06-16
Date: Thu, 15 Apr 2021 23:06:08 +0000
Message-ID: <119564.rc614447995@nixpkgs.nixlore.dev>
In-Reply-To: <119564.rc614379250@nixpkgs.nixlore.dev>
References: <119564@nixpkgs.nixlore.dev> <119564.rc614379250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119564#discussion_r614447995
X-GitHub-Login: attila-lendvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/c2ffi/default.nix b/pkgs/development/tools/misc/c2ffi/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    };
> +    "10.0.0" = {
> +      version = "2021-04-12";
> +      rev = "7371b79cdd2c0b9f091b345f362bc77f5e188f63";
> +      sha256 = "0ldpdcdfvp27f9lbnx9xb663az2i6h0jwiq996mbpxpf2mylgy59";
> +      llvmPackages = llvmPackages_10;
> +    };
> +  }.${c2ffiBranch};

@SuperSandro2000 i don't know what is that. i found this article: https://garbas.si/2016/updating-your-nix-sources.html

but there's no match for `updateFromGitHub` in the nixpkgs repo. can you please give me a keyword hint, or a URL to read?
