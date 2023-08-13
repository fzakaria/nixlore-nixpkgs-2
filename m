From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kics: 1.7.4 -> 1.7.5
Date: Sun, 13 Aug 2023 17:20:15 +0000
Message-ID: <248937.rc1292828703@nixpkgs.nixlore.dev>
In-Reply-To: <248937.patch.7f58542d9afe@nixpkgs.nixlore.dev>
References: <248937@nixpkgs.nixlore.dev> <248937.patch.7f58542d9afe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248937#discussion_r1292828703
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/kics/default.nix b/pkgs/tools/admin/kics/default.nix
> @@ -7,13 +7,13 @@
> [...]
> +  version = "1.7.5";
>  
>    src = fetchFromGitHub {
>      owner = "Checkmarx";
>      repo = "kics";
>      rev = "v${version}";
> -    sha256 = "sha256-h6ZnaknqMcW+Zp2t5RHPK/e/Ilw5yWY2fcSTJe2mVR4=";
> +    sha256 = "sha256-+/wqwWRJQKfmh4JuWppcE2444lD1PQ9rDGOsFh57AKs=";

 @patryk4815 use `hash`
