From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-ios: init at 1.0.115
Date: Mon, 19 Jun 2023 11:04:56 +0000
Message-ID: <237747.rc1233898944@nixpkgs.nixlore.dev>
In-Reply-To: <237747.patch.5b4a509dbb66@nixpkgs.nixlore.dev>
References: <237747@nixpkgs.nixlore.dev> <237747.patch.5b4a509dbb66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237747#discussion_r1233898944
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/go-ios/default.nix b/pkgs/tools/misc/go-ios/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "danielpaulus";
> +    repo = "go-ios";
> +    rev = "v${version}";
> +    sha256 = "sha256-tOaoZkbLObJJb2oTeCE1JowZ0QySKlpHXCiplGVlCMw=";
> +  };
> +
> +  vendorSha256 = "sha256-GtXnjK3tAEIj4l0HeXYjdJ4MWq824euKkfiy/vA76Sw=";

```suggestion
  vendorSha256 = "sha256-lLpvpT0QVVyy12HmtOQxagT0JNwRO7CcfkGhCpouH8w=";
```
