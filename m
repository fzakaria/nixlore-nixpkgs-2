From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] pkgs/development: switch to fetchFromGitHub part 5
Date: Mon, 01 Nov 2021 15:24:00 +0000
Message-ID: <144128.rc740299068@nixpkgs.nixlore.dev>
In-Reply-To: <144128.patch.cc8f33e08fc2@nixpkgs.nixlore.dev>
References: <144128@nixpkgs.nixlore.dev> <144128.patch.cc8f33e08fc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144128#discussion_r740299068
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vo-amrwbenc/default.nix b/pkgs/development/libraries/vo-amrwbenc/default.nix
> @@ -1,17 +1,18 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "mstorsjo";
> +    repo = "vo-amrwbenc";
> +    rev = "v${version}";
> +    sha256 = "sha256-oHhoJAI47VqBGk9cO3G5oqnHpWxA2jnJs103MwcYj+w=";
>    };
>  
> +  buildInputs = [ autoreconfHook ];

```suggestion
  nativeBuildInputs = [ autoreconfHook ];
```
