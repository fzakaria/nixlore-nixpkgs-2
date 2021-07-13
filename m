From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/snapraid: init
Date: Tue, 13 Jul 2021 19:01:49 +0000
Message-ID: <127245.rc669033422@nixpkgs.nixlore.dev>
In-Reply-To: <127245.patch.145a3d084af9@nixpkgs.nixlore.dev>
References: <127245@nixpkgs.nixlore.dev> <127245.patch.145a3d084af9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127245#discussion_r669033422
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2111.section.md b/nixos/doc/manual/release-notes/rl-2111.section.md
> @@ -18,6 +18,9 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - Users of flashrom should migrate to [programs.flashrom.enable](options.html#opt-programs.flashrom.enable) and add themselves to the `flashrom` group to be able to access programmers supported by flashrom.
>  
> +* [snapraid](https://www.snapraid.it/), a backup program for disk arrays.
> +  Available as [snapraid](options.html#opt-snapraid.enable).

```suggestion
  Available as [snapraid](#opt-snapraid.enable).
```
I believe options.html is not necessary here.
