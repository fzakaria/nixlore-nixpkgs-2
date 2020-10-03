From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] volctl: 0.6.3 -> 0.8.0
Date: Sat, 03 Oct 2020 08:20:44 +0000
Message-ID: <99410.rc499127983@nixpkgs.nixlore.dev>
In-Reply-To: <99410.patch.d3d6a67183dc@nixpkgs.nixlore.dev>
References: <99410@nixpkgs.nixlore.dev> <99410.patch.d3d6a67183dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99410#discussion_r499127983
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/volctl/default.nix b/pkgs/tools/audio/volctl/default.nix
> @@ -2,13 +2,13 @@
> [...]
>    pname = "volctl";
> -  version = "0.6.3";
> +  version = "0.8.0";
>  
>    src = fetchFromGitHub {
>      owner = "buzz";
>      repo = pname;
>      rev = version;

The tag names in the upstream repo starts with a `v` since version 0.7.0, so this download doesn't work. See the list of tags: https://github.com/buzz/volctl/releases

```suggestion
    rev = "v${version}";
```
