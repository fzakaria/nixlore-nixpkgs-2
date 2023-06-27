From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] new python population genetics modules
Date: Tue, 27 Jun 2023 21:11:34 +0000
Message-ID: <240183.rc1244364994@nixpkgs.nixlore.dev>
In-Reply-To: <240183.patch.ddc7a6c810e0@nixpkgs.nixlore.dev>
References: <240183@nixpkgs.nixlore.dev> <240183.patch.ddc7a6c810e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240183#discussion_r1244364994
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyslim/default.nix b/pkgs/development/python-modules/pyslim/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [
> +    "pyslim"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Tools for dealing with tree sequences coming to and from SLiM.";

```suggestion
    description = "Tools for dealing with tree sequences coming to and from SLiM";
```
