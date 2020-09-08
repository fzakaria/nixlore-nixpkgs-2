From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] skktools: 1.3.3 -> 1.3.4
Date: Tue, 08 Sep 2020 10:42:50 +0000
Message-ID: <97424.rc484822442@nixpkgs.nixlore.dev>
In-Reply-To: <97424.patch.8b435d9e6f5a@nixpkgs.nixlore.dev>
References: <97424@nixpkgs.nixlore.dev> <97424.patch.8b435d9e6f5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97424#discussion_r484822442
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/skk/skktools/default.nix b/pkgs/tools/inputmethods/skk/skktools/default.nix
> @@ -10,12 +10,12 @@
> [...]
> -  version = "1.3.3";
> +  version = "1.3.4";
>    src = fetchFromGitHub {
>      owner = "skk-dev";
>      repo = "skktools";
> -    rev = "c8816fe720604d4fd79f3552e99e0430ca6f2769";
> -    sha256 = "11v1i5gkxvfsipigc1w1m16ijzh85drpl694kg6ih4jfam1q4vdh";
> +    rev = "a203f981a046d8636602b2b5a2867de984daa1b1";

```suggestion
    rev = "skktools-${stdenv.lib.replaceStrings ["."] ["_"] version}";
```
