From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_pgsync:_0.7.2_=E2=86=92_0.7.3?=
Date: Fri, 17 Feb 2023 10:44:09 +0000
Message-ID: <216721.rc1109610744@nixpkgs.nixlore.dev>
In-Reply-To: <216721.patch.13be52bef65b@nixpkgs.nixlore.dev>
References: <216721@nixpkgs.nixlore.dev> <216721.patch.13be52bef65b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216721#discussion_r1109610744
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/pgsync/Gemfile.lock b/pkgs/development/tools/database/pgsync/Gemfile.lock
> @@ -2,19 +2,19 @@ GEM
> [...]
> +    slop (4.10.0)
>      tty-cursor (0.7.1)
>      tty-spinner (0.9.3)
>        tty-cursor (~> 0.7)
>  
>  PLATFORMS
> -  ruby
> +  x86_64-linux

This should be `ruby`, otherwise it won't be usable on other platforms
```suggestion
  ruby
```
