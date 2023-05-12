From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] giada: unstable-2021-09-24 -> 0.24.0
Date: Fri, 12 May 2023 10:28:26 +0000
Message-ID: <231389.rc1192195747@nixpkgs.nixlore.dev>
In-Reply-To: <231389.patch.b86fd13f26a5@nixpkgs.nixlore.dev>
References: <231389@nixpkgs.nixlore.dev> <231389.patch.b86fd13f26a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231389#discussion_r1192195747
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/giada/default.nix b/pkgs/applications/audio/giada/default.nix
> @@ -1,32 +1,36 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "monocasual";
>      repo = pname;
> -    # Using master with https://github.com/monocasual/giada/pull/509 till a new release is done.
> -    rev = "f117a8b8eef08d904ef1ab22c45f0e1fad6b8a56";
> -    sha256 = "01hb981lrsyk870zs8xph5fm0z7bbffpkxgw04hq487r804mkx9j";
> +    rev = version;

```suggestion
    rev = "v${version}";
```
