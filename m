From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] super-slicer.stable: 2.3.56.8 -> 2.3.56.9
Date: Thu, 23 Sep 2021 09:10:04 +0000
Message-ID: <136962.rc714609539@nixpkgs.nixlore.dev>
In-Reply-To: <136962.patch.17162cdbc0a5@nixpkgs.nixlore.dev>
References: <136962@nixpkgs.nixlore.dev> <136962.patch.17162cdbc0a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136962#discussion_r714609539
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/prusa-slicer/super-slicer.nix b/pkgs/applications/misc/prusa-slicer/super-slicer.nix
> @@ -1,23 +1,27 @@
> [...]
> +
> +  override = { version, sha256 }: super: {
>      inherit version pname;
>  
>      src = fetchFromGitHub {
> +      inherit sha256;
>        owner = "supermerill";
>        repo = "SuperSlicer";

```suggestion
      owner = "supermerill";
      repo = "SuperSlicer";
      inherit sha256;
```
