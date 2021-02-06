From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ht-rust: init at 0.5.0
Date: Sat, 06 Feb 2021 12:46:49 +0000
Message-ID: <112110.rc571431466@nixpkgs.nixlore.dev>
In-Reply-To: <112110.patch.2f840975669f@nixpkgs.nixlore.dev>
References: <112110@nixpkgs.nixlore.dev> <112110.patch.2f840975669f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112110#discussion_r571431466
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22662,6 +22662,8 @@ in
>  
>    ht = callPackage ../applications/editors/ht { };
>  
> +  ht-rs = callPackage ../tools/networking/ht-rust { };

I think it's good to have all of `pname`, attribute name, and directory name agree if possible.
```suggestion
  ht-rs = callPackage ../tools/networking/ht-rs { };
```
