From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tenacity: unstable-2022-06-30 -> 1.3-beta2
Date: Sat, 08 Apr 2023 18:48:04 +0000
Message-ID: <225261.rc1161145198@nixpkgs.nixlore.dev>
In-Reply-To: <225261.patch.dae0393b4b22@nixpkgs.nixlore.dev>
References: <225261@nixpkgs.nixlore.dev> <225261.patch.dae0393b4b22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225261#discussion_r1161145198
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/tenacity/default.nix b/pkgs/applications/audio/tenacity/default.nix
> @@ -49,32 +49,27 @@
> [...]
> -  src = fetchFromGitHub {
> +  src = fetchFromGitea {
> +    domain = "codeberg.org";
>      owner = "tenacityteam";
>      repo = pname;
> -    rev = "91f8b4340b159af551fff94a284c6b0f704a7932";
> -    sha256 = "sha256-4VWckXzqo2xspw9eUloDvjxQYbsHn6ghEDw+hYqJcCE=";
> +    rev = version;

```suggestion
    rev = "v${version}";
```
