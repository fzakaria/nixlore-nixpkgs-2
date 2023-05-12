From: "ners" <ners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hugegraph: init at 1.0.0
Date: Fri, 12 May 2023 15:32:23 +0000
Message-ID: <200756.rc1192522263@nixpkgs.nixlore.dev>
In-Reply-To: <200756.rc1192461439@nixpkgs.nixlore.dev>
References: <200756@nixpkgs.nixlore.dev> <200756.rc1192461439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200756#discussion_r1192522263
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/janusgraph/unwrapped.nix b/pkgs/servers/nosql/janusgraph/unwrapped.nix
> @@ -0,0 +1,102 @@
> [...]
> +, unzip
> +}:
> +
> +let
> +  pname = "janusgraph-unwrapped";
> +  version = "1.0.0-rc2";
> +  hash = "sha256-T9SBswO3u0WZfytYTlEqXCrt5Qzb+ATPJ5vnbRCk5GE=";
> +  outputHash = "sha256-h+xyTgr00ADU7nKN4+UPQnQ/YVmj6cRAPMyLMOYaS4s=";

I got a different hash when building this on my machine:
`sha256-oUfivy2o1Jvtdrb4xKBhXzenipRvC8ZLciGQnk/8qGs=`

I've updated it to that.
