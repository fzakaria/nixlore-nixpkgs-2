From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roam-research: add aarch64-darwin and x86_64-darwin support
Date: Sat, 30 Sep 2023 23:29:29 +0000
Message-ID: <258236.rc1342019563@nixpkgs.nixlore.dev>
In-Reply-To: <258236.patch.e1004162a9a5@nixpkgs.nixlore.dev>
References: <258236@nixpkgs.nixlore.dev> <258236.patch.e1004162a9a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258236#discussion_r1342019563
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/roam-research/linux.nix b/pkgs/applications/office/roam-research/linux.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +    substituteInPlace $out/share/applications/roam-research.desktop \
> +      --replace "/opt/Roam Research/roam-research" "roam-research"
> +  '';
> +
> +  dontPatchELF = true;
> +  meta = with lib; {
> +    description = "A note-taking tool for networked thought.";

```suggestion
    description = "A note-taking tool for networked thought";
```
