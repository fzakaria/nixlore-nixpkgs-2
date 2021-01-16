From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-rabbitmq-exporter: 0.25.2 -> 1.0.0-RC7.1
Date: Sat, 16 Jan 2021 09:49:54 +0000
Message-ID: <109495.rc558833421@nixpkgs.nixlore.dev>
In-Reply-To: <109495.patch.8216d34b028c@nixpkgs.nixlore.dev>
References: <109495@nixpkgs.nixlore.dev> <109495.patch.8216d34b028c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109495#discussion_r558833421
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/rabbitmq-exporter.nix b/pkgs/servers/monitoring/prometheus/rabbitmq-exporter.nix
> @@ -1,17 +1,16 @@
> [...]
>    goPackagePath = "github.com/kbudde/rabbitmq_exporter";
>  
>    src = fetchFromGitHub {
>      owner = "kbudde";
>      repo = "rabbitmq_exporter";
> -    rev = "8238c5d9ad509dab94e631cdecf3d75155fbdee4";
> -    sha256 = "1zb21jms2wlmiw5vhk1wyhv0xrv5a9y08y9q6x92hv727kjqjr6w";
> +    rev = "v1.0.0-RC7.1";

```suggestion
    rev = "v{version}";
```
