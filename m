From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cve-bin-tool: 3.0 -> 3.1.1
Date: Wed, 22 Jun 2022 20:11:00 +0000
Message-ID: <178406.rc904184850@nixpkgs.nixlore.dev>
In-Reply-To: <178406.patch.d76ec3bf39a4@nixpkgs.nixlore.dev>
References: <178406@nixpkgs.nixlore.dev> <178406.patch.d76ec3bf39a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178406#discussion_r904184850
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/cve-bin-tool/default.nix b/pkgs/tools/security/cve-bin-tool/default.nix
> @@ -25,16 +21,19 @@
> [...]
> +  version = "3.1.1";
>  
>    src = fetchFromGitHub {
>      owner = "intel";
>      repo = "cve-bin-tool";
>      rev = "v${version}";
> -    sha256 = "1fmdnlhi03fdr4d4n7ydf6m0gx0cl77n3db8ldbs3m9zryblhzpr";
> +    sha256 = "sha256:0nz3ax3ldnrzk8694x0p743g5h2zply29ljpn21llbc7ca27zdv9";

```suggestion
    sha256 = "0nz3ax3ldnrzk8694x0p743g5h2zply29ljpn21llbc7ca27zdv9";
```
