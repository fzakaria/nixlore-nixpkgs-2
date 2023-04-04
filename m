From: "developer-guy" <developer-guy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bom: 0.4.1 --> 0.5.1
Date: Tue, 04 Apr 2023 07:29:03 +0000
Message-ID: <224534.rc1156841118@nixpkgs.nixlore.dev>
In-Reply-To: <224534.rc1156784447@nixpkgs.nixlore.dev>
References: <224534@nixpkgs.nixlore.dev> <224534.rc1156784447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224534#discussion_r1156841118
X-GitHub-Login: developer-guy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/bom/default.nix b/pkgs/tools/admin/bom/default.nix
> @@ -6,7 +6,7 @@
>  
>  buildGoModule rec {
>    pname = "bom";
> -  version = "0.4.1";
> +  version = "0.5.1";

I used to use `nix hash path` to calculate the sha256, what is your method to do that?
