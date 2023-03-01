From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb: Split into tbb_2020_3 and tbb_2021_8
Date: Wed, 01 Mar 2023 07:17:27 +0000
Message-ID: <217585.rc1121255872@nixpkgs.nixlore.dev>
In-Reply-To: <217585.rc1121214533@nixpkgs.nixlore.dev>
References: <217585@nixpkgs.nixlore.dev> <217585.rc1121214533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217585#discussion_r1121255872
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tbb/2020_3.nix b/pkgs/development/libraries/tbb/2020_3.nix
> @@ -0,0 +1,104 @@
> [...]
> +      expressing parallelism in a C++ program. It is a library that helps you
> +      take advantage of multi-core processor performance without having to be a
> +      threading expert. Intel TBB is not just a threads-replacement library. It
> +      represents a higher-level, task-based parallelism that abstracts platform
> +      details and threading mechanisms for scalability and performance.
> +    '';
> +    platforms = platforms.unix;
> +    maintainers = with maintainers; [ thoughtpolice tmarkus ];

1. i guess the changes are needed
2. this was suggested by @SuperSandro2000 in https://github.com/NixOS/nixpkgs/pull/214762#discussion_r1111990017
3. @hesiod i guess you did that?
