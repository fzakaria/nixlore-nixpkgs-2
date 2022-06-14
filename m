From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-appraise: 2018-02-26 -> unstable-2022-04-13
Date: Tue, 14 Jun 2022 20:41:30 +0000
Message-ID: <176441.rc897300807@nixpkgs.nixlore.dev>
In-Reply-To: <176441.patch.db8f61ceb327@nixpkgs.nixlore.dev>
References: <176441@nixpkgs.nixlore.dev> <176441.patch.db8f61ceb327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176441#discussion_r897300807
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-appraise/default.nix b/pkgs/applications/version-management/git-and-tools/git-appraise/default.nix
> @@ -1,23 +1,22 @@
> [...]
> +  pname = "git-appraise";
> +  version = "unstable-2022-04-13";
> +  rev = "99aeb0e71544d3e1952e208c339b1aec70968cf3";
>  
>    src = fetchFromGitHub {
>      inherit rev;
>      owner = "google";
>      repo = "git-appraise";

```suggestion

  src = fetchFromGitHub {
    owner = "google";
    repo = "git-appraise";
    rev = "99aeb0e71544d3e1952e208c339b1aec70968cf3";
```
