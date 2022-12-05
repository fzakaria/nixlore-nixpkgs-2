From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcfly: update description to latest from repo
Date: Mon, 05 Dec 2022 19:57:17 +0000
Message-ID: <204073.rc1040031410@nixpkgs.nixlore.dev>
In-Reply-To: <204073.patch.30b36b9874f3@nixpkgs.nixlore.dev>
References: <204073@nixpkgs.nixlore.dev> <204073.patch.30b36b9874f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204073#discussion_r1040031410
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mcfly/default.nix b/pkgs/tools/misc/mcfly/default.nix
> @@ -21,7 +21,7 @@ rustPlatform.buildRustPackage rec {
>  
>    meta = with lib; {
>      homepage = "https://github.com/cantino/mcfly";
> -    description = "An upgraded ctrl-r for Bash whose history results make sense for what you're working on right now";
> +    description = "An upgraded ctrl-r where history results make sense for what you're working on right now.";

```suggestion
    description = "An upgraded ctrl-r where history results make sense for what you're working on right now";
```

No period per https://nixos.org/manual/nixpkgs/stable/#var-meta-description
