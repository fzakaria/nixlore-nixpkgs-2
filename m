From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lv2: 1.18.2 -> 1.18.10
Date: Sat, 18 Mar 2023 22:41:36 +0000
Message-ID: <220902.rc1141194329@nixpkgs.nixlore.dev>
In-Reply-To: <220902.rc1134675878@nixpkgs.nixlore.dev>
References: <220902@nixpkgs.nixlore.dev> <220902.rc1134675878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220902#discussion_r1141194329
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/audio/lv2/default.nix b/pkgs/development/libraries/audio/lv2/default.nix
> @@ -1,45 +1,73 @@
> [...]
> -    sha256 = "sha256-TokfvHRMBYVb6136gugisUkX3Wbpj4K4Iw29HHqy4F4=";
> +    url = "https://lv2plug.in/spec/${pname}-${version}.tar.xz";
> +    hash = "sha256-eMUbzyG1Tli7Yymsy7Ta4Dsu15tSD5oB5zS9neUwlT8=";
>    };
>  
>    nativeBuildInputs = [
> +    asciidoc
> +    codespell

Disabled docs for now.
