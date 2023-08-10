From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hexbinhex: init at 1.1
Date: Thu, 10 Aug 2023 20:34:56 +0000
Message-ID: <245844.rc1290652060@nixpkgs.nixlore.dev>
In-Reply-To: <245844.r1572687059@nixpkgs.nixlore.dev>
References: <245844@nixpkgs.nixlore.dev> <245844.r1572687059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245844#discussion_r1290652060
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hexbinhex/default.nix b/pkgs/tools/misc/hexbinhex/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  pname = "hexbinhex";
> +  version = "unstable-2023-03-31";
> +
> +  src = fetchFromGitHub {
> +    owner = "dj-on-github";
> +    repo = "hexbinhex";
> +    rev = "41802864f4d281a852a5dc83d377a83013264485";
> +    sha256 = "sha256-ODHaVG0mEQ7yY0iNJOudU08ElxqEiyr4oHAHRrlpd28=";

```suggestion
    hash = "sha256-ODHaVG0mEQ7yY0iNJOudU08ElxqEiyr4oHAHRrlpd28=";
```
