From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ardour: add a videoSupport option, harvid: init at 0.8.3, xjadeo: init at 0.8.10
Date: Sat, 06 Mar 2021 20:08:42 +0000
Message-ID: <115121.rc588925257@nixpkgs.nixlore.dev>
In-Reply-To: <115121.patch.a346a9faa487@nixpkgs.nixlore.dev>
References: <115121@nixpkgs.nixlore.dev> <115121.patch.a346a9faa487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115121#discussion_r588925257
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/xjadeo/default.nix b/pkgs/tools/video/xjadeo/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  pname = "xjadeo";
> +  version = "0.8.10";
> +
> +  src = fetchFromGitHub {
> +    owner = "x42";
> +    repo = "xjadeo";
> +    rev = "v${version}";
> +    sha256 = "0cwh3zimrysyank3x1bcysdz59f8srqdca7jwv97ri3y63dlhifj";

```suggestion
    sha256 = "0dma4cjgbrpy16x63zvfr0xss4lryl0zw7nvixvhq2f6z8day1ds";
```
