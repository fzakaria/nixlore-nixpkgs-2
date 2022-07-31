From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-cola: 3.12.0 -> 4.0.1
Date: Sun, 31 Jul 2022 20:58:37 +0000
Message-ID: <178560.rc934038570@nixpkgs.nixlore.dev>
In-Reply-To: <178560.patch.45230a2f233a@nixpkgs.nixlore.dev>
References: <178560@nixpkgs.nixlore.dev> <178560.patch.45230a2f233a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178560#discussion_r934038570
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-cola/default.nix b/pkgs/applications/version-management/git-and-tools/git-cola/default.nix
> @@ -1,21 +1,21 @@
> [...]
> +  version = "4.0.1";
>  
>    src = fetchFromGitHub {
>      owner = "git-cola";
>      repo = "git-cola";
>      rev = "v${version}";
> -    sha256 = "1f8jpfa916nszj431cmp41bxj2m76k2n8qnscqgxrc0k3pnnp3wc";
> +    sha256 = "sha256-xCGXPGZa4K9f37kZRerfUY+Y7atRdqld5rxj0VYdziU=";

```suggestion
    hash = "sha256-xCGXPGZa4K9f37kZRerfUY+Y7atRdqld5rxj0VYdziU=";
```
