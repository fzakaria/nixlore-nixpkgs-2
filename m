From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spruce: Update to use go117
Date: Thu, 10 Feb 2022 08:15:10 +0000
Message-ID: <158915.rc803402721@nixpkgs.nixlore.dev>
In-Reply-To: <158915.patch.59dffa413ad6@nixpkgs.nixlore.dev>
References: <158915@nixpkgs.nixlore.dev> <158915.patch.59dffa413ad6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158915#discussion_r803402721
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/spruce/default.nix b/pkgs/development/tools/misc/spruce/default.nix
> @@ -2,17 +2,17 @@
>  
>  buildGoModule rec {
>    pname = "spruce";
> -  version = "1.29.0";
> +  version = "unstable-20220210";

>https://github.com/NixOS/nixpkgs/blob/master/doc/contributing/coding-conventions.chapter.md

> The date must be in "YYYY-MM-DD" format.

```suggestion
  version = "unstable-2022-02-10";
```

Commit subject should be `spruce: 1.29.0 -> unstable-2022-02-10`
