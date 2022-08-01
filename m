From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] quickder: 1.3.0 -> 1.7.1
Date: Mon, 01 Aug 2022 21:17:13 +0000
Message-ID: <184588.rc934926891@nixpkgs.nixlore.dev>
In-Reply-To: <184588.patch.e542233b795e@nixpkgs.nixlore.dev>
References: <184588@nixpkgs.nixlore.dev> <184588.patch.e542233b795e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184588#discussion_r934926891
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/arpa2cm/default.nix b/pkgs/development/tools/build-managers/arpa2cm/default.nix
> @@ -2,10 +2,10 @@
> [...]
> +  version = "1.0.4";
>  
>    src = fetchFromGitLab {
> -    sha256 = "sha256-1z0fH8vZJiPkY/C654us9s2BULM1tlvvYcszNqk34yI=";
> +    sha256 = "sha256-2vb/7UL+uWGrQNh8yOZ3gih5G1/eOp064hF78SDsPGk=";
>      rev = "v${version}";
>      repo = pname;
>      owner = "arpa2";

```suggestion
    owner = "arpa2";
    repo = pname;
    rev = "v${version}";
    sha256 = "sha256-2vb/7UL+uWGrQNh8yOZ3gih5G1/eOp064hF78SDsPGk=";
```
