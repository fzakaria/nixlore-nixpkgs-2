From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rpcs3: 0.0.19-12975-37383f421 -> 0.0.20-13222-8c2fd5095
Date: Wed, 02 Feb 2022 13:48:48 +0000
Message-ID: <156544.rc797623707@nixpkgs.nixlore.dev>
In-Reply-To: <156544.rc797450093@nixpkgs.nixlore.dev>
References: <156544@nixpkgs.nixlore.dev> <156544.rc797450093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156544#discussion_r797623707
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/rpcs3/default.nix b/pkgs/misc/emulators/rpcs3/default.nix
> @@ -8,30 +8,54 @@
> [...]
> -    #define RPCS3_GIT_VERSION "${gitVersion}"
> +    #define RPCS3_GIT_VERSION "${rpcs3GitVersion}"
>      #define RPCS3_GIT_FULL_BRANCH "RPCS3/rpcs3/master"
>      #define RPCS3_GIT_BRANCH "HEAD"
>      #define RPCS3_GIT_VERSION_NO_UPDATE 1
>      EOF
> +
> +    # Hack around LLVMs ittapi dodgyness

Done, I've just removed the offending code
