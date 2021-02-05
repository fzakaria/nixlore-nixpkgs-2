From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prometheus: Added package prometheus-slurm-exporter
Date: Fri, 05 Feb 2021 11:14:10 +0000
Message-ID: <112010.rc570895159@nixpkgs.nixlore.dev>
In-Reply-To: <112010.patch.d6e20751abba@nixpkgs.nixlore.dev>
References: <112010@nixpkgs.nixlore.dev> <112010.patch.d6e20751abba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112010#discussion_r570895159
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/slurm-exporter.nix b/pkgs/servers/monitoring/prometheus/slurm-exporter.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  goPackagePath = "github.com/vpenso/prometheus-slurm-exporter";
> +
> +  src = fetchFromGitHub {
> +    rev = version;
> +    owner = "vpenso";
> +    repo = "prometheus-slurm-exporter";
> +    sha256 = "02d71q0pzgidn63x6hqz48kih3qw3dqlmwb09wgrcahdvjhrviqq";

```suggestion
    owner = "vpenso";
    repo = "prometheus-slurm-exporter";
    rev = version;
    sha256 = "02d71q0pzgidn63x6hqz48kih3qw3dqlmwb09wgrcahdvjhrviqq";
```
