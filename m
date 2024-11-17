From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtcqs: init at 0.6.2
Date: Sun, 17 Nov 2024 16:36:06 +0000
Message-ID: <260371.rc1845520045@nixpkgs.nixlore.dev>
In-Reply-To: <260371.patch.75bc05018a71@nixpkgs.nixlore.dev>
References: <260371@nixpkgs.nixlore.dev> <260371.patch.75bc05018a71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260371#discussion_r1845520045
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rt/rtcqs/package.nix b/pkgs/by-name/rt/rtcqs/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    hash = "sha256-DfeV9kGhdMf6hZ1iNJ0L3HUn7m8c1gRK5cjtJNUAvJI=";
> +  };
> +
> +  build-system = with python3.pkgs; [ setuptools ];
> +  dependencies = with python3.pkgs; [ tkinter pysimplegui ];
> +
> +  meta = with lib; {
> +    description = "utility to analyze and detect linux audio bottlenecks on your system";

```suggestion
    description = "Utility to analyze and detect Linux audio bottlenecks on your system";
```
