From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tubeup: unbreak
Date: Thu, 19 Nov 2020 06:45:50 +0000
Message-ID: <104222.rc526628492@nixpkgs.nixlore.dev>
In-Reply-To: <104222.patch.6bc595771445@nixpkgs.nixlore.dev>
References: <104222@nixpkgs.nixlore.dev> <104222.patch.6bc595771445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104222#discussion_r526628492
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/youtube-dlc/default.nix b/pkgs/development/python-modules/youtube-dlc/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  version = "2020.11.11.post3";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "WqoKpfvVPZrN+pW6s8JoApJusn5CXyPcg9VcsY8R0FM=";
> +  };
> +
> +  outputs = [ "out" "dev" ];

```suggestion
```

common for python packages to use this to pass runtime packages
```
cat ./result-dev/nix-support/propagated-build-inputs
/nix/store/18656kvqazm74bj7k3mdkwmdlqfyf581-python3-3.8.6  /nix/store/wwsf5czpcmxbqzqv5p623cc40jdn6cg0-python3.8-youtube_dlc-2020.11.11.post3
```
