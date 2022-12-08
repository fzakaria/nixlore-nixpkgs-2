From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] prometheus-smartctl-exporter: unstable-2020-11-14 -> 0.9.1
Date: Thu, 08 Dec 2022 10:58:34 +0000
Message-ID: <205123.rc1043223530@nixpkgs.nixlore.dev>
In-Reply-To: <205123.patch.4848003a6657@nixpkgs.nixlore.dev>
References: <205123@nixpkgs.nixlore.dev> <205123.patch.4848003a6657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205123#discussion_r1043223530
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/smartctl-exporter/default.nix b/pkgs/servers/monitoring/prometheus/smartctl-exporter/default.nix
> @@ -1,42 +1,33 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "prometheus-community";
>      repo = pname;
> -    rev = "e27581d56ad80340fb076d3ce22cef337ed76679";
> -    sha256 = "sha256-iWaFDjVLBIAA9zGe0utbuvmEdA3R5lge0iCh3j2JfE8=";
> +    rev = "v${version}";
> +    sha256 = "sha256-fc1NZ5QwzR/jJkeaDm5PMT4wBFFlqZOXKTJMBJWKJJ8=";

```suggestion
    rev = "refs/tags/v${version}";
    hash = "sha256-fc1NZ5QwzR/jJkeaDm5PMT4wBFFlqZOXKTJMBJWKJJ8=";
```
