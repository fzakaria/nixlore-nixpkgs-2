From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calligra: 3.2.1 -> 3.2.1-unstable-2023-05-28
Date: Mon, 29 May 2023 08:52:52 +0000
Message-ID: <234745.rc1209088695@nixpkgs.nixlore.dev>
In-Reply-To: <234745.patch.458843b8005f@nixpkgs.nixlore.dev>
References: <234745@nixpkgs.nixlore.dev> <234745.patch.458843b8005f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234745#discussion_r1209088695
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/calligra/default.nix b/pkgs/applications/office/calligra/default.nix
> @@ -14,28 +14,17 @@
>  
>  mkDerivation rec {
>    pname = "calligra";
> -  version = "3.2.1";
> +  version = "3.3.0";

```suggestion
  version = "unstable-2023-05-28";
```
