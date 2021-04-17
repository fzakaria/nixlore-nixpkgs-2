From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sta: unstable-2016-01-25 -> unstable-2020-05-10
Date: Sat, 17 Apr 2021 17:22:08 +0000
Message-ID: <119722.rc615280220@nixpkgs.nixlore.dev>
In-Reply-To: <119722.patch.7f412547a697@nixpkgs.nixlore.dev>
References: <119722@nixpkgs.nixlore.dev> <119722.patch.7f412547a697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119722#discussion_r615280220
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/sta/default.nix b/pkgs/tools/misc/sta/default.nix
> @@ -1,13 +1,18 @@
> [...]
>      repo = "sta";
> -    rev = "2aa2a6035dde88b24978b875e4c45e0e296f77ed";
> -    sha256 = "05804f106nb89yvdd0csvpd5skwvnr9x4qr3maqzaw0qr055mrsk";
> +    rev = "566e3a77b103aa27a5f77ada8e068edf700f26ef";
> +    sha256 = "1v20di90ckl405rj5pn6lxlpxh2m2b3y9h2snjvk0k9sihk7w7d5";
>    };
>  
>    buildInputs = [ autoreconfHook ];

```suggestion
  nativeBuildInputs = [ autoreconfHook ];
```
