From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sngrep: 1.4.9 -> 1.4.10
Date: Fri, 11 Mar 2022 16:29:24 +0000
Message-ID: <163610.rc824877355@nixpkgs.nixlore.dev>
In-Reply-To: <163610.patch.3abf98e46ca5@nixpkgs.nixlore.dev>
References: <163610@nixpkgs.nixlore.dev> <163610.patch.3abf98e46ca5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163610#discussion_r824877355
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sniffers/sngrep/default.nix b/pkgs/applications/networking/sniffers/sngrep/default.nix
> @@ -12,13 +12,13 @@
> [...]
> +  version = "1.4.10";
>  
>    src = fetchFromGitHub {
>      owner = "irontec";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-92wPRDFSoIOYFv3XKdsuYH8j3D8kXyg++q6VpIIMGDg=";
> +    sha256 = "sha256-P618QLk85W0oPisAGiRfpCgHCddKutUkGjwdfgsV4Es=";

```diff
-    sha256 = "sha256-P618QLk85W0oPisAGiRfpCgHCddKutUkGjwdfgsV4Es=";
+    sha256 = "P618QLk85W0oPisAGiRfpCgHCddKutUkGjwdfgsV4Es=";
```
