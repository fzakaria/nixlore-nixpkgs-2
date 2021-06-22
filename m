From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pony-corral: 0.5.0 -> 0.5.1
Date: Tue, 22 Jun 2021 00:33:31 +0000
Message-ID: <127695.rc655793640@nixpkgs.nixlore.dev>
In-Reply-To: <127695.patch.82800acd6432@nixpkgs.nixlore.dev>
References: <127695@nixpkgs.nixlore.dev> <127695.patch.82800acd6432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127695#discussion_r655793640
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ponyc/pony-corral.nix b/pkgs/development/compilers/ponyc/pony-corral.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "0.5.1";
>  
>    src = fetchFromGitHub {
>      owner = "ponylang";
>      repo = pname;
>      rev = version;
> -    sha256 = "sha256-mQ/SxnppChZ+6PKVo5VM+QiNn94F4qJT1kQSrwXTa7k=";
> +    sha256 = "sha256:1g4dkf5hsnykn3x6yx6ycjzmzzr1nwl59lj13j7zyka1ibv53hwf";

```suggestion
    sha256 = "1g4dkf5hsnykn3x6yx6ycjzmzzr1nwl59lj13j7zyka1ibv53hwf";
```
