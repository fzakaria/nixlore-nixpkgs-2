From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uhubctl: 2.2.0 -> 2.3.0
Date: Thu, 04 Feb 2021 15:36:39 +0000
Message-ID: <111929.rc570321982@nixpkgs.nixlore.dev>
In-Reply-To: <111929.patch.99fdcb8acd2b@nixpkgs.nixlore.dev>
References: <111929@nixpkgs.nixlore.dev> <111929.patch.99fdcb8acd2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111929#discussion_r570321982
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/uhubctl/default.nix b/pkgs/tools/misc/uhubctl/default.nix
> @@ -5,13 +5,13 @@
> [...]
>    pname = "uhubctl";
> -  version = "2.2.0";
> +  version = "2.3.0";
>  
>    src = fetchFromGitHub {
>      owner = "mvp";
>      repo = "uhubctl";
>      rev = "refs/tags/v${version}";

```suggestion
    rev = "v${version}";
```
