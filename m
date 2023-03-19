From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iir1: fix package name
Date: Sun, 19 Mar 2023 04:03:02 +0000
Message-ID: <221942.rc1141252104@nixpkgs.nixlore.dev>
In-Reply-To: <221942.patch.7de35ca1cc84@nixpkgs.nixlore.dev>
References: <221942@nixpkgs.nixlore.dev> <221942.patch.7de35ca1cc84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221942#discussion_r1141252104
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/iir1/default.nix b/pkgs/development/libraries/iir1/default.nix
> @@ -5,12 +5,12 @@
> [...]
> -  pname = "irr1";
> +  pname = "iir1";
>    version = "1.9.4";
>  
>    src = fetchFromGitHub {
>      owner = "berndporr";
> -    repo = "iir1";
> +    repo = pname;

Keep it as before:

```suggestion
    repo = "iir1";
```
