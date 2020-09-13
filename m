From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitoxide: 0.3.0 -> 0.4.0
Date: Sun, 13 Sep 2020 15:26:34 +0000
Message-ID: <97893.rc487542901@nixpkgs.nixlore.dev>
In-Reply-To: <97893.patch.2f6c1eac7b50@nixpkgs.nixlore.dev>
References: <97893@nixpkgs.nixlore.dev> <97893.patch.2f6c1eac7b50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97893#discussion_r487542901
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitoxide/default.nix b/pkgs/applications/version-management/gitoxide/default.nix
> @@ -1,24 +1,29 @@
> [...]
>  
>    meta = with lib; {
>      description =
>        "A command-line application for interacting with git repositories";
>      homepage = "https://github.com/Byron/gitoxide";
> -    # NOTE: the master branch is dual-licensed with APACHE but v0.3.0 is only MIT
> -    license = licenses.mit;
> +    license = with licenses; [ mit asl20 ];

```suggestion
    license = with licenses; [ mit /* or */ asl20 ];
```

Which it the convention if either license can be used.
