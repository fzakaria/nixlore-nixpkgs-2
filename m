From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arkade: 0.9.23 -> 0.9.26
Date: Fri, 11 Aug 2023 15:30:25 +0000
Message-ID: <248294.rc1291510668@nixpkgs.nixlore.dev>
In-Reply-To: <248294.patch.b4783e277b5d@nixpkgs.nixlore.dev>
References: <248294@nixpkgs.nixlore.dev> <248294.patch.b4783e277b5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248294#discussion_r1291510668
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/arkade/default.nix b/pkgs/applications/networking/cluster/arkade/default.nix
> @@ -7,20 +7,20 @@
> [...]
> +  version = "0.9.26";
>  
>    src = fetchFromGitHub {
>      owner = "alexellis";
>      repo = "arkade";
>      rev = version;
> -    sha256 = "sha256-opq6XurS3hWI7U3fukTy2VdxxVJAO16mCjd6CZyAJ1w=";
> +    sha256 = "sha256-difvEmFfwH7+d2qAcNwTcydP0WHDvHkOSXilaWLrHoM=";

```suggestion
    hash = "sha256-difvEmFfwH7+d2qAcNwTcydP0WHDvHkOSXilaWLrHoM=";
```
