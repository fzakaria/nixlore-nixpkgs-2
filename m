From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] djenrandom: init at 1.0
Date: Thu, 10 Aug 2023 20:21:31 +0000
Message-ID: <245757.rc1290639918@nixpkgs.nixlore.dev>
In-Reply-To: <245757.patch.33c4d1eba0dc@nixpkgs.nixlore.dev>
References: <245757@nixpkgs.nixlore.dev> <245757.patch.33c4d1eba0dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245757#discussion_r1290639918
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/djenrandom/default.nix b/pkgs/tools/misc/djenrandom/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  pname = "djenrandom";
> +  version = "1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "dj-on-github";
> +    repo = "djenrandom";
> +    rev = "${version}";
> +    sha256 = "sha256-r5UT8z8vvFZDffsl6CqBXuvBaZ/sl1WLxJi26CxkpAw=";

```suggestion
    hash = "sha256-r5UT8z8vvFZDffsl6CqBXuvBaZ/sl1WLxJi26CxkpAw=";
```
