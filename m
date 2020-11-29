From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdl-dump: init at 2020-07-28
Date: Sun, 29 Nov 2020 00:37:33 +0000
Message-ID: <101243.rc532124066@nixpkgs.nixlore.dev>
In-Reply-To: <101243.patch.8c162af0ae58@nixpkgs.nixlore.dev>
References: <101243@nixpkgs.nixlore.dev> <101243.patch.8c162af0ae58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101243#discussion_r532124066
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hdl-dump/default.nix b/pkgs/tools/misc/hdl-dump/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  version = "0.9.2.20202807";
> +  pname = "hdl_dump";
> +
> +  # playstation2/hdl-dump is outdated
> +  src = fetchFromGitHub {
> +    owner = "AKuHAK";
> +    repo = "hdl-dump";
> +    rev = "be37e112a44772a1341c867dc3dfee7381ce9e59";

```suggestion
    rev = version;
```
