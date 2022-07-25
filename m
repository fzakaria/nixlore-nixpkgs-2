From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] joshuto: 0.9.3 -> 0.9.4
Date: Mon, 25 Jul 2022 06:15:46 +0000
Message-ID: <182736.rc928504003@nixpkgs.nixlore.dev>
In-Reply-To: <182736.patch.1da61bc1a4b4@nixpkgs.nixlore.dev>
References: <182736@nixpkgs.nixlore.dev> <182736.patch.1da61bc1a4b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182736#discussion_r928504003
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/file-managers/joshuto/default.nix b/pkgs/applications/file-managers/joshuto/default.nix
> @@ -2,23 +2,23 @@
> [...]
>    pname = "joshuto";
> -  version = "0.9.3";
> +  version = "v0.9.4";
>  
>    src = fetchFromGitHub {
>      owner = "kamiyaa";
>      repo = pname;
>      rev = version;

```suggestion
    rev = "v${version}";
```
