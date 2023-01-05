From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmt: 1.17 -> 1.18
Date: Thu, 05 Jan 2023 04:48:20 +0000
Message-ID: <166372.rc1062106429@nixpkgs.nixlore.dev>
In-Reply-To: <166372.patch.8e01188bdfd8@nixpkgs.nixlore.dev>
References: <166372@nixpkgs.nixlore.dev> <166372.patch.8e01188bdfd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166372#discussion_r1062106429
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/cmt/default.nix b/pkgs/applications/audio/cmt/default.nix
> @@ -5,11 +5,11 @@
> [...]
>    pname = "cmt";
> -  version = "1.17";
> +  version = "1.18";
>  
>    src = fetchurl {
>      url = "http://www.ladspa.org/download/cmt_${version}.tgz";
> -    sha256 = "07xd0xmwpa0j12813jpf87fr9hwzihii5l35mp8ady7xxfmxfmpb";
> +    sha256 = "sha256-qC+GNt4fSto4ahmaAXqc13Wkm0nnFrEejdP3I8k99so=";

nit
```suggestion
    hash = "sha256-qC+GNt4fSto4ahmaAXqc13Wkm0nnFrEejdP3I8k99so=";
```
