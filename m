From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 0.99.1-0 -> 0.100.0-153
Date: Mon, 20 Jul 2020 00:00:56 +0000
Message-ID: <93485.rc456972601@nixpkgs.nixlore.dev>
In-Reply-To: <93485.patch.107a1b2a7afa@nixpkgs.nixlore.dev>
References: <93485@nixpkgs.nixlore.dev> <93485.patch.107a1b2a7afa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93485#discussion_r456972601
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/tailscale/default.nix b/pkgs/servers/tailscale/default.nix
> @@ -2,24 +2,24 @@
> [...]
> +  version = "0.100.0-153";
>  
>    src = fetchFromGitHub {
>      owner = "tailscale";
>      repo = "tailscale";
> -    rev = "v0.99.1";
> -    sha256 = "1kq4x5xknv0qq6n78xj5wjbf6svbdyw4nzs7z5gjb3ylj2vl97pb";
> +    rev = "c06d2a851325b7b1f3f0ef99fe794df023d6ff8f";

```suggestion
    rev = "v${version}";
```
besides that, LGTM
