From: "jbgosselin" <jbgosselin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lima: 0.13.0 -> 0.14.2
Date: Thu, 15 Dec 2022 16:37:13 +0000
Message-ID: <205976.rc1049879001@nixpkgs.nixlore.dev>
In-Reply-To: <205976.rc1048130724@nixpkgs.nixlore.dev>
References: <205976@nixpkgs.nixlore.dev> <205976.rc1048130724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205976#discussion_r1049879001
X-GitHub-Login: jbgosselin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/lima/default.nix b/pkgs/applications/virtualization/lima/default.nix
> @@ -8,16 +8,16 @@
>  
>  buildGoModule rec {
>    pname = "lima";
> -  version = "0.13.0";
> +  version = "0.14.0";

And I have a feeling that it requires `codesign` in order to be able to use the new virtualization framework :(
