From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ani-cli: 2.2 -> 3.2
Date: Fri, 29 Jul 2022 13:25:45 +0000
Message-ID: <180037.rc933262997@nixpkgs.nixlore.dev>
In-Reply-To: <180037.patch.732a50c31455@nixpkgs.nixlore.dev>
References: <180037@nixpkgs.nixlore.dev> <180037.patch.732a50c31455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180037#discussion_r933262997
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/ani-cli/default.nix b/pkgs/applications/video/ani-cli/default.nix
> @@ -12,24 +14,26 @@
> [...]
> +  version = "3.2";
>  
>    src = fetchFromGitHub {
>      owner = "pystardust";
>      repo = "ani-cli";
>      rev = "v${version}";
> -    sha256 = "sha256-B/bIGrSQmKZFh3PpsbwivR2QKLMHIypWLxWuufiFHw4=";
> +    sha256 = "LSyqcJX+bPW/qtO3FaZh9RaXW2xeGc/9tdC2CmhDwUw=";

```suggestion
    sha256 = "sha256-LSyqcJX+bPW/qtO3FaZh9RaXW2xeGc/9tdC2CmhDwUw=";
```
