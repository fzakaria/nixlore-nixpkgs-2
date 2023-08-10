From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-conduit: 0.5.0 -> 0.6.0
Date: Thu, 10 Aug 2023 20:48:08 +0000
Message-ID: <248409.rc1290663690@nixpkgs.nixlore.dev>
In-Reply-To: <248409.patch.f8e105c51347@nixpkgs.nixlore.dev>
References: <248409@nixpkgs.nixlore.dev> <248409.patch.f8e105c51347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248409#discussion_r1290663690
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-conduit/default.nix b/pkgs/servers/matrix-conduit/default.nix
> @@ -1,14 +1,14 @@
> [...]
> +  version = "0.6.0";
>  
>    src = fetchFromGitLab {
>      owner = "famedly";
>      repo = "conduit";
>      rev = "v${version}";
> -    sha256 = "sha256-GSCpmn6XRbmnfH31R9c6QW3/pez9KHPjI99dR+ln0P4=";
> +    sha256 = "sha256-TpNssMHvSKcxJMas5lQNWEbIv09u4/niBN2C27Mp0JY=";

```suggestion
    hash = "sha256-TpNssMHvSKcxJMas5lQNWEbIv09u4/niBN2C27Mp0JY=";
```
