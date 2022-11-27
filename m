From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] undocker: init at 1.0.3
Date: Sun, 27 Nov 2022 23:05:41 +0000
Message-ID: <202205.rc1033026329@nixpkgs.nixlore.dev>
In-Reply-To: <202205.patch.98156284c2f5@nixpkgs.nixlore.dev>
References: <202205@nixpkgs.nixlore.dev> <202205.patch.98156284c2f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202205#discussion_r1033026329
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/undocker/default.nix b/pkgs/tools/misc/undocker/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  vendorSha256 = "pQpattmS9VmO3ZIQUFn66az8GSmB4IvYhTTCFn6SUmo=";
> +
> +  meta = with lib; {
> +    homepage = "https://git.sr.ht/~motiejus/undocker";
> +    description = "A CLI tool to convert a Docker image to a flattened rootfs tarball";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [jordanisaacs];

```suggestion
    maintainers = with maintainers; [ jordanisaacs ];
```
