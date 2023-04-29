From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayback: init at 0.19.1
Date: Sat, 29 Apr 2023 19:18:15 +0000
Message-ID: <228935.rc1181117873@nixpkgs.nixlore.dev>
In-Reply-To: <228935.patch.142ca91f3687@nixpkgs.nixlore.dev>
References: <228935@nixpkgs.nixlore.dev> <228935.patch.142ca91f3687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228935#discussion_r1181117873
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/wayback/default.nix b/pkgs/tools/misc/wayback/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  vendorHash = "sha256-TC4uwJswpD5oKqF/rpXqU/h+k0jErwhguT/LkdBA83Y=";
> +
> +  doCheck = false;
> +
> +  src = fetchFromGitHub {
> +    owner = "wabarc";
> +    repo = pname;
> +    rev = "546785ea2ac950fd29e961586de1c167fac11ee8";

```suggestion
    rev = "v${version}";
```
