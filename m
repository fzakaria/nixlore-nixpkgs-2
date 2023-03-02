From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] home-assistant: 2023.2.5 -> 2023.3.0
Date: Thu, 02 Mar 2023 19:34:15 +0000
Message-ID: <219095.rc1123612635@nixpkgs.nixlore.dev>
In-Reply-To: <219095.patch.2bdf9b045211@nixpkgs.nixlore.dev>
References: <219095@nixpkgs.nixlore.dev> <219095.patch.2bdf9b045211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219095#discussion_r1123612635
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyairnow/default.nix b/pkgs/development/python-modules/pyairnow/default.nix
> @@ -13,24 +12,16 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "asymworks";
>      repo = pname;
> -    rev = "v${version}";
> -    sha256 = "1hkpfl8rdwyzqrr1drqlmcw3xpv3pi1jf19h1divspbzwarqxs1c";
> +    rev = "refs/tags/v${version}";
> +    sha256 = "sha256-aab+3xrEiCjysa+DzXWelQwz8V2tr74y8v0NpDZiuTk=";

```suggestion
    hash = "sha256-aab+3xrEiCjysa+DzXWelQwz8V2tr74y8v0NpDZiuTk=";
```
