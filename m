From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argocd: 2.3.2 -> 2.3.3
Date: Wed, 06 Apr 2022 06:11:37 +0000
Message-ID: <167299.rc843501803@nixpkgs.nixlore.dev>
In-Reply-To: <167299.patch.a18a398b17a6@nixpkgs.nixlore.dev>
References: <167299@nixpkgs.nixlore.dev> <167299.patch.a18a398b17a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167299#discussion_r843501803
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/argocd/default.nix b/pkgs/applications/networking/cluster/argocd/default.nix
> @@ -2,20 +2,17 @@
> [...]
> -  # Update commit to match the tag above
> -  # TODO make updadeScript
> -  commit = "ecc2af9dcaa12975e654cde8cbbeaffbb315f75c";
>  
>    src = fetchFromGitHub {
>      owner = "argoproj";
>      repo = "argo-cd";
>      rev = tag;

```suggestion
    rev = "v${version}";
```
