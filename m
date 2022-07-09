From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vala-language-server: 0.48.4 -> 0.48.5
Date: Sat, 09 Jul 2022 14:37:26 +0000
Message-ID: <180861.rc917274855@nixpkgs.nixlore.dev>
In-Reply-To: <180861.patch.f6411523e399@nixpkgs.nixlore.dev>
References: <180861@nixpkgs.nixlore.dev> <180861.patch.f6411523e399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180861#discussion_r917274855
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vala-language-server/default.nix b/pkgs/development/tools/vala-language-server/default.nix
> @@ -15,13 +15,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "vala-language-server";
> -  version = "0.48.4";
> +  version = "0.48.5";
>  
>    src = fetchFromGitHub {
>      owner = "Prince781";

```suggestion
    owner = "vala-lang";
```

Please also update homepage.
