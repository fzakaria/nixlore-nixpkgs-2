From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.solo-python: 0.0.27 -> 0.0.30
Date: Sun, 30 May 2021 13:44:43 +0000
Message-ID: <124949.rc642079037@nixpkgs.nixlore.dev>
In-Reply-To: <124949.patch.3b941360f209@nixpkgs.nixlore.dev>
References: <124949@nixpkgs.nixlore.dev> <124949.patch.3b941360f209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124949#discussion_r642079037
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/solo-python/default.nix b/pkgs/development/python-modules/solo-python/default.nix
> @@ -14,15 +14,15 @@
> [...]
>    disabled = pythonOlder "3.6"; # only python>=3.6 is supported
>  
>    src = fetchFromGitHub {
>      owner = "solokeys";
>      repo = pname;
>      rev = version;
> -    sha256 = "sha256-OCiKa6mnqJGoNCC4KqI+hMw22tzhdN63x9/KujNJqcE=";
> +    sha256 = "0hr4w33m5kf23vyq6advlmyhjqp3i7p34y6iqy61mc06a0zxq9yv";

I'm getting a mismatch with `nix-review`:

```bash
hash mismatch in fixed-output derivation '/nix/store/zzi3z0r84kf7izn40piq675n0lzrz5nx-source':
  wanted: sha256:0hr4w33m5kf23vyq6advlmyhjqp3i7p34y6iqy61mc06a0zxq9yv
  got:    sha256:1i9kybp08qfcdx6m4wl7ij40y1v17mvvhcdg7zglwfakblf69w41
```
