From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dra-cla: init at 2023-03-10
Date: Sat, 13 May 2023 01:47:34 +0000
Message-ID: <229504.rc1192898462@nixpkgs.nixlore.dev>
In-Reply-To: <229504.patch.63c4d4328d38@nixpkgs.nixlore.dev>
References: <229504@nixpkgs.nixlore.dev> <229504.patch.63c4d4328d38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229504#discussion_r1192898462
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/dra-cla/default.nix b/pkgs/applications/video/dra-cla/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  pname = "dra-cla";
> +  version = "unstable-2023-03-10";
> +
> +  src = fetchgit {
> +    url = "https://github.com/CoolnsX/dra-cla";
> +    rev = "fd5e43bb32b5bc9013382917d1efacda9c3071a8";
> +    hash = "sha256-SMtuflVsxe0PWmzabSDy+vhIN2bTqyiYAT/T1ChY+xY=";
> +  };

This should be changed to the github wrapper:
```suggestion
  src = fetchFromGitHub {
    owner = "CoolnsX";
    repo = "dra-cla";
    rev = "fd5e43bb32b5bc9013382917d1efacda9c3071a8";
    hash = "sha256-zT31tzsm5OM99vz8DzGCdPmnemiwiJpKccYwECnUgOQ=";
  };
```
