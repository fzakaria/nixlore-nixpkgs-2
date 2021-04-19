From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] giph: init at 1.1.1
Date: Mon, 19 Apr 2021 15:16:04 +0000
Message-ID: <119871.rc615939460@nixpkgs.nixlore.dev>
In-Reply-To: <119871.patch.3ee493146d77@nixpkgs.nixlore.dev>
References: <119871@nixpkgs.nixlore.dev> <119871.patch.3ee493146d77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119871#discussion_r615939460
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2540,6 +2540,8 @@ in
>  
>    gif-for-cli = callPackage ../tools/misc/gif-for-cli { };
>  
> +  giph = callPackage ../applications/video/giph/default.nix { };

```suggestion
  giph = callPackage ../applications/video/giph { };
```
`default.nix` is inferred when specifying a directory.
