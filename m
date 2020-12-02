From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Firefox nix addon support
Date: Wed, 02 Dec 2020 08:32:40 +0000
Message-ID: <91724.rc533981036@nixpkgs.nixlore.dev>
In-Reply-To: <91724.patch.b89c0fcebd6e@nixpkgs.nixlore.dev>
References: <91724@nixpkgs.nixlore.dev> <91724.patch.b89c0fcebd6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91724#discussion_r533981036
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -326,6 +326,8 @@ in
>  
>    fetchhg = callPackage ../build-support/fetchhg { };
>  
> +  fetchfirefoxaddon = callPackage ../build-support/fetchfirefoxaddon {};

Also many old fetchers deviate from it, it would be nice
to use camelCase because this is what we use for many
other nix function/builders as well:

```suggestion
  fetchFirefoxAddon = callPackage ../build-support/fetchfirefoxaddon {};
```

This makes it easier to distinguish between packages and builder functions.
