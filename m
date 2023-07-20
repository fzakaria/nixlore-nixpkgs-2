From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] virtiofsd: 1.6.1 -> 1.7.0
Date: Thu, 20 Jul 2023 23:04:45 +0000
Message-ID: <244585.rc1270066206@nixpkgs.nixlore.dev>
In-Reply-To: <244585.patch.a6f4eb0eadb9@nixpkgs.nixlore.dev>
References: <244585@nixpkgs.nixlore.dev> <244585.patch.a6f4eb0eadb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244585#discussion_r1270066206
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/misc/virtiofsd/default.nix b/pkgs/servers/misc/virtiofsd/default.nix
> @@ -2,25 +2,16 @@
> [...]
> +  version = "1.7.0";
>  
>    src = fetchFromGitLab {
>      owner = "virtio-fs";
>      repo = "virtiofsd";
>      rev = "v${version}";
> -    sha256 = "/KL1LH/3txWrZPjvuYmSkNb93euB+Whd2YofIuf/cMg=";
> +    sha256 = "sha256-YihxXoWcJHy7IT27x9TOM46R66IfosLz8ZKFsWCL3K0=";

```suggestion
    hash = "sha256-YihxXoWcJHy7IT27x9TOM46R66IfosLz8ZKFsWCL3K0=";
```
but not important
