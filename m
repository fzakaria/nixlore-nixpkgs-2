From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/sources: remove 2 usages of toString on a path which will be read using fileContents
Date: Sun, 06 Nov 2022 18:12:32 +0000
Message-ID: <199812.rc1014871193@nixpkgs.nixlore.dev>
In-Reply-To: <199812.rc1014825650@nixpkgs.nixlore.dev>
References: <199812@nixpkgs.nixlore.dev> <199812.rc1014825650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199812#discussion_r1014871193
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/sources.nix b/lib/sources.nix
> @@ -175,8 +175,8 @@ let
>    */
>    commitIdFromGitRepo =
>      let readCommitFromFile = file: path:
> -        let fileName       = toString path + "/" + file;
> -            packedRefsName = toString path + "/packed-refs";
> +        let fileName       = path + "/" + file;

Thanks
