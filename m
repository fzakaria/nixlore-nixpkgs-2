From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] librepcb: 0.1.4 -> 0.1.5
Date: Wed, 04 Nov 2020 22:18:54 +0000
Message-ID: <99659.rc517664329@nixpkgs.nixlore.dev>
In-Reply-To: <99659.patch.2c3b8f29154f@nixpkgs.nixlore.dev>
References: <99659@nixpkgs.nixlore.dev> <99659.patch.2c3b8f29154f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99659#discussion_r517664329
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/librepcb/default.nix b/pkgs/applications/science/electronics/librepcb/default.nix
> @@ -2,14 +2,14 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "LibrePCB";
>      repo = "LibrePCB";
>      fetchSubmodules = true;
> -    rev = "ae04eef5a71b5ba66ae2cee6b631c1c933ace535";
> -    sha256 = "0wk5qny1jb6n4mwyyrs7syir3hmwxlwazcd80bpxharmsj7p0rzc";
> +    rev = "a435c5095c6f94df4da130fe832ea97f42d17901";

```suggestion
    rev = version;
```
