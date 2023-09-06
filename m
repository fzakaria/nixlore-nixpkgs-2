From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xandikos: 0.2.8 -> 0.2.10
Date: Wed, 06 Sep 2023 18:26:22 +0000
Message-ID: <253612.rc1317671919@nixpkgs.nixlore.dev>
In-Reply-To: <253612.patch.42deb69b51cb@nixpkgs.nixlore.dev>
References: <253612@nixpkgs.nixlore.dev> <253612.patch.42deb69b51cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253612#discussion_r1317671919
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/xandikos/default.nix b/pkgs/servers/xandikos/default.nix
> @@ -1,38 +1,71 @@
> [...]
> +  disabled = pythonOlder "3.9";
>  
>    src = fetchFromGitHub {
>      owner = "jelmer";
>      repo = "xandikos";
>      rev = "v${version}";
> -    sha256 = "sha256-KDDk0QSOjwivJFz3vLk+g4vZMlSuX2FiOgHJfDJkpwg=";
> +    sha256 = "sha256-SqU/K3b8OML3PvFmP7L5R3Ub9vbW66xRpf79mgFZPfc=";

Could migrate to hash here.

```diff
-    sha256 = "sha256-KDDk0QSOjwivJFz3vLk+g4vZMlSuX2FiOgHJfDJkpwg=";
+    hash = "sha256-SqU/K3b8OML3PvFmP7L5R3Ub9vbW66xRpf79mgFZPfc=";
```
