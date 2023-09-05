From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riemann_c_client: Optional TLS support & other changes
Date: Tue, 05 Sep 2023 22:18:01 +0000
Message-ID: <243131.rc1316476209@nixpkgs.nixlore.dev>
In-Reply-To: <243131.patch.04a8a0924929@nixpkgs.nixlore.dev>
References: <243131@nixpkgs.nixlore.dev> <243131.patch.04a8a0924929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243131#discussion_r1316476209
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/riemann-c-client/default.nix b/pkgs/tools/misc/riemann-c-client/default.nix
> @@ -1,27 +1,39 @@
> [...]
> -  src = fetchFromGitHub {
> -    owner = "algernon";
> -    repo = "riemann-c-client";
> +  src = fetchgit {
> +    url = "https://git.madhouse-project.org/algernon/riemann-c-client.git";
>      rev = "riemann-c-client-${version}";
> -    sha256 = "sha256-LuI9XFDPx0qw/+kkpXd0FOMESERAp31R1+ttkGuJnPA=";
> +    sha256 = "sha256-UaB/iMJh1t0K99FRwmMkRci8juKPro9vf8pNlEao5Ho=";

```suggestion
    hash = "sha256-UaB/iMJh1t0K99FRwmMkRci8juKPro9vf8pNlEao5Ho=";
```
