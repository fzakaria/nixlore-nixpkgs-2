From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] felix-fm: 2.7.0 -> 2.8.0
Date: Thu, 24 Aug 2023 22:46:23 +0000
Message-ID: <251232.rc1304944161@nixpkgs.nixlore.dev>
In-Reply-To: <251232.patch.2aa870904857@nixpkgs.nixlore.dev>
References: <251232@nixpkgs.nixlore.dev> <251232.patch.2aa870904857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251232#discussion_r1304944161
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/file-managers/felix-fm/default.nix b/pkgs/applications/file-managers/felix-fm/default.nix
> @@ -9,16 +9,16 @@
> [...]
>    pname = "felix";
> -  version = "2.7.0";
> +  version = "2.8.0";
>  
>    src = fetchFromGitHub {
>      owner = "kyoheiu";
> -    repo = pname;
> +    repo = "felix";

What's the reason behind this change?
