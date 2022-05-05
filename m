From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timeular: 4.7.1 -> 4.8.0
Date: Thu, 05 May 2022 18:26:26 +0000
Message-ID: <171693.rc866197104@nixpkgs.nixlore.dev>
In-Reply-To: <171693.rc866190425@nixpkgs.nixlore.dev>
References: <171693@nixpkgs.nixlore.dev> <171693.rc866190425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171693#discussion_r866197104
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/timeular/default.nix b/pkgs/applications/office/timeular/default.nix
> @@ -7,13 +7,13 @@
>  }:
>  
>  let
> -  version = "4.7.1";
> +  version = "4.8.0";
>    pname = "timeular";
>    name = "${pname}-${version}";

you have to remove the references to it and then instead inherit pname and version
