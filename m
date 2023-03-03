From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uptime-kuma: 1.20.0 -> 1.21.2
Date: Fri, 03 Mar 2023 21:07:52 +0000
Message-ID: <218483.rc1125011120@nixpkgs.nixlore.dev>
In-Reply-To: <218483.patch.2b8d42a720c0@nixpkgs.nixlore.dev>
References: <218483@nixpkgs.nixlore.dev> <218483.patch.2b8d42a720c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218483#discussion_r1125011120
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/uptime-kuma/default.nix b/pkgs/servers/monitoring/uptime-kuma/default.nix
> @@ -38,6 +38,7 @@ buildNpmPackage rec {
>    meta = with lib; {
>      description = "A fancy self-hosted monitoring tool";
>      homepage = "https://github.com/louislam/uptime-kuma";
> +    changelog = "https://github.com/louislam/uptime-kuma/releases/tag/${version}";
>      license = licenses.mit;
>      maintainers = with maintainers; [ julienmalka ];

```suggestion
    maintainers = with maintainers; [ julienmalka ];
    # FileNotFoundError: [Errno 2] No such file or directory: 'xcrun'
    broken = stdenv.isDarwin;
```
