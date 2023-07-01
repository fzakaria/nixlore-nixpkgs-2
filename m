From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uptime-kuma: 1.21.3 -> 1.22.0
Date: Sat, 01 Jul 2023 20:56:43 +0000
Message-ID: <240748.rc1248974320@nixpkgs.nixlore.dev>
In-Reply-To: <240748.patch.14c259efbeb2@nixpkgs.nixlore.dev>
References: <240748@nixpkgs.nixlore.dev> <240748.patch.14c259efbeb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240748#discussion_r1248974320
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/uptime-kuma/default.nix b/pkgs/servers/monitoring/uptime-kuma/default.nix
> @@ -2,16 +2,16 @@
> [...]
> +  version = "1.22.0";
>  
>    src = fetchFromGitHub {
>      owner = "louislam";
>      repo = "uptime-kuma";
>      rev = version;
> -    sha256 = "sha256-hNtD8R8nDwO+uJ5WD8TxaCyYD7ESvBPmcv7iT7NAu6s=";
> +    sha256 = "sha256-fy+r0DBiH1u9Ub7Fpgk9YuB2EdkDClk67zyxLMqMk3E=";

```suggestion
    hash = "sha256-fy+r0DBiH1u9Ub7Fpgk9YuB2EdkDClk67zyxLMqMk3E=";
```
