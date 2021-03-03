From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yara: 4.0.1 -> 4.0.5
Date: Wed, 03 Mar 2021 23:54:42 +0000
Message-ID: <114562.rc586901729@nixpkgs.nixlore.dev>
In-Reply-To: <114562.patch.e7b4f9b91e6c@nixpkgs.nixlore.dev>
References: <114562@nixpkgs.nixlore.dev> <114562.patch.e7b4f9b91e6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114562#discussion_r586901729
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/yara/default.nix b/pkgs/tools/security/yara/default.nix
> @@ -10,14 +11,14 @@
> [...]
>    pname = "yara";
>  
>    src = fetchFromGitHub {
>      owner = "VirusTotal";
>      repo = "yara";
>      rev = "v${version}";
> -    sha256 = "0dy8jf0pdn0wilxy1pj6pqjxg7icxkwax09w54np87gl9p00f5rk";
> +    sha256 = "0dy8jf0pdn0wilxffff6pqjxg7icxkwax09w54np87gl9p00f5rk";

```suggestion
    sha256 = "1gkdll2ygdlqy1f27a5b84gw2bq75ss7acsx06yhiss90qwdaalq";
```
