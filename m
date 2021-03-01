From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Systemtap: 4.1 -> 4.5
Date: Mon, 01 Mar 2021 10:16:32 +0000
Message-ID: <114691.rc584591771@nixpkgs.nixlore.dev>
In-Reply-To: <114691.patch.14783d58ab74@nixpkgs.nixlore.dev>
References: <114691@nixpkgs.nixlore.dev> <114691.patch.14783d58ab74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114691#discussion_r584591771
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/profiling/systemtap/default.nix b/pkgs/development/tools/profiling/systemtap/default.nix
> @@ -16,6 +16,7 @@ let
>      pname = "systemtap";
>      inherit version;
>      src = fetchgit { inherit url rev sha256; };
> +    patches = [./PR27001.patch];

```suggestion
    patches = [ ./PR27001.patch ];
```
