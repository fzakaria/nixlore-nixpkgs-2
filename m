From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update idevicerestore to 1.0.0 (+ required libraries to latest stable releases)
Date: Sun, 06 Dec 2020 22:03:48 +0000
Message-ID: <105846.rc537133679@nixpkgs.nixlore.dev>
In-Reply-To: <105846.patch.93a919f97d4a@nixpkgs.nixlore.dev>
References: <105846@nixpkgs.nixlore.dev> <105846.patch.93a919f97d4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105846#discussion_r537133679
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libimobiledevice/default.nix b/pkgs/development/libraries/libimobiledevice/default.nix
> @@ -3,13 +3,13 @@
> [...]
> +  version = "1.3.0";
>  
>    src = fetchFromGitHub {
>      owner = pname;
>      repo = pname;
> -    rev = "61babf5f54e7734ebf3044af4c6294524d4b29b5";
> -    sha256 = "02dnq6xza72li52kk4p2ak0gq2js3ssfp2fpjlgsv0bbn5mkg2hi";
> +    rev = "1.3.0";

```suggestion
    rev = version;
```
