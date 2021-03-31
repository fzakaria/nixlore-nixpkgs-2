From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tektoncd-cli: 0.17.0 -> 0.17.1
Date: Wed, 31 Mar 2021 14:47:59 +0000
Message-ID: <118136.rc604965561@nixpkgs.nixlore.dev>
In-Reply-To: <118136.patch.e291ddadbe6c@nixpkgs.nixlore.dev>
References: <118136@nixpkgs.nixlore.dev> <118136.patch.e291ddadbe6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118136#discussion_r604965561
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/tektoncd-cli/default.nix b/pkgs/applications/networking/cluster/tektoncd-cli/default.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "0.17.1";
>  
>    src = fetchFromGitHub {
>      owner = "tektoncd";
>      repo = "cli";
>      rev = "v${version}";
> -    sha256 = "sha256-IyYlmatgcVbUj1WCPAFVOIgn1iHM80P4ie6d1YD3ISM=";
> +    sha256 = "sha256-TmQJfu8tCL1sbkrEzbKM51Yev0N2Pl341ZTyOfTtR5U=";

```suggestion
    sha256 = "08skfixdankwb7d3vg1gfnw15gnwyhrflab4m38dr51bkm4161f7";
```
