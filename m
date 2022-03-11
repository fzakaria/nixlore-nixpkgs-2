From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roxterm: 3.11.1 -> 3.12.1
Date: Fri, 11 Mar 2022 16:48:09 +0000
Message-ID: <163593.rc824894199@nixpkgs.nixlore.dev>
In-Reply-To: <163593.patch.57a7e9417584@nixpkgs.nixlore.dev>
References: <163593@nixpkgs.nixlore.dev> <163593.patch.57a7e9417584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163593#discussion_r824894199
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/roxterm/default.nix b/pkgs/applications/terminal-emulators/roxterm/default.nix
> @@ -6,13 +6,13 @@
> [...]
> +  version = "3.12.1";
>  
>    src = fetchFromGitHub {
>      owner = "realh";
>      repo = "roxterm";
>      rev = version;
> -    sha256 = "1n7588bl83sp51jwjq97f526c7fkh0kq90idw3nayb4zmi530irx";
> +    sha256 = "sha256-jVcf/nrEq8dM8rw40ZhXGJjt3DQLroCePtIAdAsVIfs=";

```diff
-    sha256 = "sha256-jVcf/nrEq8dM8rw40ZhXGJjt3DQLroCePtIAdAsVIfs=";
+    sha256 = "jVcf/nrEq8dM8rw40ZhXGJjt3DQLroCePtIAdAsVIfs=";
```
