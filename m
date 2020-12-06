From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update idevicerestore to 1.0.0 (+ required libraries to latest stable releases)
Date: Sun, 06 Dec 2020 22:04:21 +0000
Message-ID: <105846.rc537133774@nixpkgs.nixlore.dev>
In-Reply-To: <105846.patch.666b9957216e@nixpkgs.nixlore.dev>
References: <105846@nixpkgs.nixlore.dev> <105846.patch.666b9957216e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105846#discussion_r537133774
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/ifuse/default.nix b/pkgs/tools/filesystems/ifuse/default.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "1.1.4";
>  
>    src = fetchFromGitHub {
>      owner = "libimobiledevice";
>      repo = pname;
> -    rev = "e75d32c34d0e8b80320f0a007d5ecbb3f55ef7f0";
> -    sha256 = "1b9w2i0sliswlkkb890l9i0rxrf631xywxf8ihygfmjdsfw47h1m";
> +    rev = "1.1.4";

```suggestion
    rev = version;
```
