From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-index-unwrapped: unstable-2023-01-03 -> 0.1.3
Date: Tue, 10 Jan 2023 17:15:58 +0000
Message-ID: <210054.rc1066061032@nixpkgs.nixlore.dev>
In-Reply-To: <210054.patch.428bf8fa4454@nixpkgs.nixlore.dev>
References: <210054@nixpkgs.nixlore.dev> <210054.patch.428bf8fa4454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210054#discussion_r1066061032
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix-index/default.nix b/pkgs/tools/package-management/nix-index/default.nix
> @@ -1,22 +1,22 @@
> [...]
> +  version = "0.1.3";
>  
>    src = fetchFromGitHub {
>      owner = "bennofs";
>      repo = "nix-index";
> -    rev = "36ff1aac466392fb2d7043fd3e196667a531374b";
> -    sha256 = "sha256-QXUqz7SiUBDOBKiALdtWNEPhS/EAM8pEEtazGcTCzvM=";
> +    rev = "cc446260753a2e498d9aec6e1e042a1a0355f5ed";

```suggestion
    rev = "v${version}";
```

the hashes would need to be updated respectively as well
