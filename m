From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacevim: init at v1.5.0
Date: Fri, 17 Jul 2020 21:45:34 +0000
Message-ID: <93365.rc456687573@nixpkgs.nixlore.dev>
In-Reply-To: <93365.rc456685095@nixpkgs.nixlore.dev>
References: <93365@nixpkgs.nixlore.dev> <93365.rc456685095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93365#discussion_r456687573
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2241,6 +2241,8 @@ in
>  
>    socklog = callPackage ../tools/system/socklog { };
>  
> +  spacevim = callpackage ../applications/editors/spacevim {};

```suggestion
  spacevim = callPackage ../applications/editors/spacevim { };
```
